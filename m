From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacious: GTK backend disabled (-Dgtk=false) drops 16 plugins; upstream GTK UI is still maintained
Date: Wed, 21 Oct 2026 04:19:46 +0000
Message-ID: <566392.c6307944574@nixpkgs.nixlore.dev>
In-Reply-To: <566392@nixpkgs.nixlore.dev>
References: <566392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566392#issuecomment-6307944574
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no longer pursuing this — not because upstream dropped GTK (they didn't: 2026 still has
`gtkui`/`libaudgui` fixes, and 4.4's release notes say GTK support is "no longer considered
legacy"), but because the cost doesn't match the benefit on the nixpkgs side:

- **+1.72 MiB closure** (measured on 4.6.1), and two build inputs: `gtk3` for both packages,
  `json-glib` for `audacious-plugins` (`lyrics-gtk` fails to configure without it)
- `audacious-bare` and `audacious-plugins` **have to be switched together** — they share the
  plugin ABI
- non-obvious one I hit while testing: flipping **only** `-Dgtk=true` makes the GTK UI abort on
  File > Open Files. GTK's file chooser needs `org.gtk.Settings.FileChooser`, and nothing sets
  `GSETTINGS_SCHEMA_DIR` because the binary is only wrapped by `qt6.wrapQtAppsHook`. It needs
  `wrapGAppsHook3` + `dontWrapGApps = true` + `qtWrapperArgs+=("${gappsWrapperArgs[@]}")` in
  `preFixup` (the usual Qt+GTK combination, cf. `brewtarget`, `beamerpresenter`).

For a second-class, opt-in interface (upstream has added new features to Qt only since 4.0;
Playback History was Qt-only in 4.5 and only reached GTK in 4.6), that's more than I want to
carry in nixpkgs. Leaving `-Dgtk=false` alone.

If a maintainer does want it: the above is the working recipe, and #93240's rationale
("development of the GTK version seems to have ceased") is factually outdated today.
