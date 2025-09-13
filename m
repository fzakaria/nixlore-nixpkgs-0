From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use finalAttrs.version
Date: Sat, 13 Sep 2025 11:06:08 +0000
Message-ID: <442587.rc2346386777@nixpkgs.nixlore.dev>
In-Reply-To: <442587.patch.7ca8298b9ade@nixpkgs.nixlore.dev>
References: <442587@nixpkgs.nixlore.dev> <442587.patch.7ca8298b9ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442587#discussion_r2346386777
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -491,7 +490,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonOption "sbat-distro-summary" "NixOS")
>      (lib.mesonOption "sbat-distro-url" "https://nixos.org/")
>      (lib.mesonOption "sbat-distro-pkgname" pname)

How about we also:

```suggestion
    (lib.mesonOption "sbat-distro-pkgname" finalAttrs.pname)
```
