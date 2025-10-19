From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppcodec, nitrokey-app: fix build failure with cmake 4
Date: Sun, 19 Oct 2025 03:43:35 +0000
Message-ID: <453359.rc2442742679@nixpkgs.nixlore.dev>
In-Reply-To: <453359.patch.649e76f77a6f@nixpkgs.nixlore.dev>
References: <453359@nixpkgs.nixlore.dev> <453359.patch.649e76f77a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453359#discussion_r2442742679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppcodec/package.nix b/pkgs/by-name/cp/cppcodec/package.nix
> @@ -16,6 +17,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches = [
> +    # CMake 2.8 is deprecated and is no longer supported by CMake > 4
> +    # https://github.com/NixOS/nixpkgs/issues/445447
> +    # Luckily, this has been fixed on master.
> +    (fetchpatch {
> +      name = "modernize-cmake.patch";
> +      url = "https://github.com/tplgy/cppcodec/commit/8019b8b580f8573c33c50372baec7039dfe5a8ce.patch";
> +      sha256 = "sha256-0MCx3nTsey4Qonx+lyexbcxut0qIHOJZbkJ9u23Zuv8=";

```suggestion
      hash = "sha256-0MCx3nTsey4Qonx+lyexbcxut0qIHOJZbkJ9u23Zuv8=";
```
