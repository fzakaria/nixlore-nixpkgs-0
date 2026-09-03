From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Thu, 03 Sep 2026 15:17:14 +0000
Message-ID: <553326.rc3925953802@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3925953802
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-libdbm/package.nix b/pkgs/by-name/je/jetbrains-libdbm/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  lib,
> +  libx11,
> +  pkg-config,
> +  stdenv,
> +}:
> +let
> +  libdbusmenu-jb = callPackage ./libdbusmenu.nix { };
> +in

Nit: we could make this overridable by doing:
```suggestion
  libdbusmenu-jb ? callPackage ./libdbusmenu.nix { },
}:
```
(not super important)
