From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Sun, 05 Apr 2026 21:37:09 +0000
Message-ID: <504588.rc3037386041@nixpkgs.nixlore.dev>
In-Reply-To: <504588.rc3006744561@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.rc3006744561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r3037386041
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,106 @@
> +{
> +  lib,
> +  stdenv,

You're right that it would work — the only references to `stdenv` in this expression are `hostPlatform.isLinux` checks, which are identical on `stdenvNoCC`.

That said, I'd prefer to keep `stdenv` for two reasons:

1. `buildRustPackage` uses `constructDrv = stdenv.mkDerivation` internally ([source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-package/default.nix)), so the actual build always goes through the regular stdenv regardless of what the package expression imports. Switching to `stdenvNoCC` would only affect the binding name, not the build.

2. I searched nixpkgs and couldn't find any `buildRustPackage` package that uses `stdenvNoCC` as its primary stdenv. All comparable Rust GUI packages (alacritty, zed-editor, lapce, rio, sniffnet, wezterm) use `stdenv`.

I'd rather follow the established convention here.
