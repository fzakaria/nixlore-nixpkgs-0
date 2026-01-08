From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starship-jj: init at 0.7.0
Date: Thu, 08 Jan 2026 11:24:40 +0000
Message-ID: <466889.rc2671974877@nixpkgs.nixlore.dev>
In-Reply-To: <466889.patch.c560c39f9492@nixpkgs.nixlore.dev>
References: <466889@nixpkgs.nixlore.dev> <466889.patch.c560c39f9492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466889#discussion_r2671974877
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starship-jj/package.nix b/pkgs/by-name/st/starship-jj/package.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  fetchCrate,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
using such lambdas where supported (Rust builder does support them) allows better override recursion + lets you reference implicit attrs, like `finalPackage` (might be needed for `passthru.tests`; not needed here currently)
