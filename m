From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utpm: 0-unstable-2024-12-17 -> 0.2.0
Date: Wed, 06 Aug 2025 14:30:09 +0000
Message-ID: <431420.rc2257382091@nixpkgs.nixlore.dev>
In-Reply-To: <431420.patch.bdb07037deb8@nixpkgs.nixlore.dev>
References: <431420@nixpkgs.nixlore.dev> <431420.patch.bdb07037deb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431420#discussion_r2257382091
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
> @@ -5,19 +5,19 @@
>    openssl,
>    pkg-config,
>  }:
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage rec {

prefer finalAttrs over rec (allows for a bit more convenient recursion)
```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
(and a closing bracket at the end)
