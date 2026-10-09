From: "OptimoSupreme" <OptimoSupreme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-control-center: depend on gdm for the org.gnome.login-screen schema
Date: Fri, 09 Oct 2026 03:56:59 +0000
Message-ID: <571973.c6073953879@nixpkgs.nixlore.dev>
In-Reply-To: <571973@nixpkgs.nixlore.dev>
References: <571973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571973#issuecomment-6073953879
X-GitHub-Login: OptimoSupreme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #561427 was closed, #568876 by @kanru proposes fixing the same symptom from the GDM module, by adding `gdm` to `services.desktopManager.gnome.sessionPath` when `services.fprintd.enable` is set. Thanks @kanru for tracking it down independently to the same `org.gnome.login-screen` lookup in `cc-user-page.c`. I'd still suggest fixing it in the gnome-control-center package rather than in the module:

- `sessionPath` is documented as a last resort ("Note that this should be a last resort; patching the package is preferred (see GPaste)"), and the review on #561427 asked for the g-c-c wrapper, which already carries mutter's schemas the same way: https://github.com/NixOS/nixpkgs/pull/561427#issuecomment-5593272370
- `sessionPath` does more than expose the schema. Every entry lands in `environment.systemPackages`, and because gdm ships GObject introspection data, `${gdm}/lib` is appended to `LD_LIBRARY_PATH` and `GI_TYPELIB_PATH` for every process in the session (`environment.extraInit` in gnome.nix). The wrapper change only affects Settings.
- The dependency belongs to the consumer. The Users panel needs this schema whenever it runs, whichever display manager module is configured and whether or not fprintd is enabled. With the wrapper fix the package behaves like upstream in any session; with the module fix it only works when the gdm module, the GNOME module and fprintd are all enabled together.
- Closure cost is the same in practice: about 22 MB (gdm, xorg-server, plymouth), paths already present on any system running GDM.

If an explicit `--prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath gdm}"` in `preFixup` is preferred over `gdm` in `buildInputs`, I'm happy to switch to that.
