From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskscan: fix `cmake-4` build failure
Date: Tue, 04 Nov 2025 05:37:27 +0000
Message-ID: <458258.rc2488785080@nixpkgs.nixlore.dev>
In-Reply-To: <458258.patch.1cbde5195556@nixpkgs.nixlore.dev>
References: <458258@nixpkgs.nixlore.dev> <458258.patch.1cbde5195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458258#discussion_r2488785080
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskscan/package.nix b/pkgs/by-name/di/diskscan/package.nix
> @@ -18,6 +19,16 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # cmake-4 support:
> +    #   https://github.com/baruch/diskscan/pull/77
> +    (fetchpatch {
> +      name = "cmake-4.patch";
> +      url = "https://github.com/baruch/diskscan/commit/6e342469dcab32be7a33109a4d394141d5c905b5.patch?full_index=1";

```suggestion
      url = "https://github.com/baruch/diskscan/commit/6e342469dcab32be7a33109a4d394141d5c905b5.patch";
```
only needed for fetchpatch2
