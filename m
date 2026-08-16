From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 16:23:42 +0000
Message-ID: <553326.rc3792213126@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3792213126
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-libdbm/package.nix b/pkgs/by-name/je/jetbrains-libdbm/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    configureFlags = old.configureFlags ++ [
> +      "--enable-static"
> +    ];
> +    postInstall = ''
> +      mkdir -p $out/lib
> +      cp libdbusmenu-glib/.libs/libdbusmenu-glib.a $out/lib
> +    '';
> +  });

Again, strictly speaking this violates the no `overrideAttrs` [policy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs). Here, we can make an exception because it isn't being introduced by this PR; it's just being moved into by-name.

Unlike the above example, we don't have the benefit of both sides being maintained by the same team, so it's harder to justify keeping this long term.

IIUC, the main issue with using overrideAttrs to override the `src` here is that the base-package's build script can drift over time and this override can silently break. In this case, the [base package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/libdbusmenu/package.nix) isn't excessively large, so it probably makes sense to fully re-implement it at `pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix` instead of overriding it.
