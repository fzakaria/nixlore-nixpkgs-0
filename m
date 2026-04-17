From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tux-manager: init at 1.0.8
Date: Fri, 17 Apr 2026 16:36:54 +0000
Message-ID: <510611.rc3101820475@nixpkgs.nixlore.dev>
In-Reply-To: <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
References: <510611@nixpkgs.nixlore.dev> <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510611#discussion_r3101820475
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tux-manager/package.nix b/pkgs/by-name/tu/tux-manager/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  kdePackages,
> +  makeDesktopItem,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
using the [finalAttrs pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) obviates the need for rec.
