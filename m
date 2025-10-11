From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduit: fix reproducibility by not leaking kernel version
Date: Sat, 11 Oct 2025 09:29:59 +0000
Message-ID: <450843.rc2422683625@nixpkgs.nixlore.dev>
In-Reply-To: <450843.patch.0ea3da2861cf@nixpkgs.nixlore.dev>
References: <450843@nixpkgs.nixlore.dev> <450843.patch.0ea3da2861cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450843#discussion_r2422683625
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
> @@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> +    # Don't leak kernel version into the build output for reproducibility
> +    "-DCMAKE_SYSTEM_VERSION="

```suggestion
    (lib.cmakeFeature "CMAKE_SYSTEM_VERSION" "")
```
Would this work?
