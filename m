From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] radiotray-ng: 0.2.9 -> 0.2.10.1; adopt as maintainer
Date: Sat, 03 Jan 2026 15:13:37 +0000
Message-ID: <476505.rc2658970635@nixpkgs.nixlore.dev>
In-Reply-To: <476505.patch.957dad692a9a@nixpkgs.nixlore.dev>
References: <476505@nixpkgs.nixlore.dev> <476505.patch.957dad692a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476505#discussion_r2658970635
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
> @@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    cmakeFlags = [
> -    "-DBUILD_TESTS=${if doCheck then "ON" else "OFF"}"
> +    "-DBUILD_TESTS=${if finalAttrs.doCheck then "ON" else "OFF"}"

```suggestion
   (lib.cmakebool "BUILD_TESTS" finalAttrs.doCheck)
```
