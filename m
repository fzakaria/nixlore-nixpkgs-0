From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeycomb-refinery: 1.19.0 -> 3.0.0
Date: Fri, 24 Oct 2025 14:55:58 +0000
Message-ID: <455258.rc2460904703@nixpkgs.nixlore.dev>
In-Reply-To: <455258.patch.35548a7fc324@nixpkgs.nixlore.dev>
References: <455258@nixpkgs.nixlore.dev> <455258.patch.35548a7fc324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455258#discussion_r2460904703
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/honeycomb-refinery/package.nix b/pkgs/by-name/ho/honeycomb-refinery/package.nix
> @@ -24,23 +26,33 @@ buildGoModule rec {
>      ./0001-add-NO_REDIS_TEST-env-var-that-disables-Redis-requir.patch
>    ];
>  
> -  excludedPackages = [ "cmd/test_redimem" ];
> +  excludedPackages = [
> +    "LICENSES"

I guess this is an artifact of how Go will just assume certain directory structures are packages that should be built? without excluding `LICENSES` we get this error:
```
main module (github.com/honeycombio/refinery) does not contain package github.com/honeycombio/refinery/LICENSES/github.com/hashicorp/golang-lru/v2
```
