From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: fix cygwin build
Date: Sat, 24 Jan 2026 18:57:21 +0000
Message-ID: <483426.rc2724498964@nixpkgs.nixlore.dev>
In-Reply-To: <483426.patch.e73a1743e7b5@nixpkgs.nixlore.dev>
References: <483426@nixpkgs.nixlore.dev> <483426.patch.e73a1743e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483426#discussion_r2724498964
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
> @@ -25,7 +25,8 @@
>  
>    withAWS ?
>      # Default is this way because there have been issues building this dependency
> -    lib.meta.availableOn stdenv.hostPlatform aws-c-common,
> +    # TODO: aws-crt-cpp is broken on cygwin, find a good way to check that here
> +    lib.meta.availableOn stdenv.hostPlatform aws-c-common && !stdenv.hostPlatform.isCygwin,

Maybe smth like:

```suggestion
    lib.meta.availableOn stdenv.hostPlatform aws-c-common
    && !(if lib.versionAtLeast (lib.versions.majorMinor version) "2.33" then aws-crt-cpp else aws-sdk-cpp).meta.broken
```

…and add to `aws-crt-cpp.meta`:

```nix
    broken = stdenv.hostPlatform.isCygwin;
```

…?
