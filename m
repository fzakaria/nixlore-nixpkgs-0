From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 13.0.0 -> 15.0.0
Date: Wed, 22 Apr 2026 18:36:15 +0000
Message-ID: <507326.rc3126140372@nixpkgs.nixlore.dev>
In-Reply-To: <507326.patch.842819403d01@nixpkgs.nixlore.dev>
References: <507326@nixpkgs.nixlore.dev> <507326.patch.842819403d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507326#discussion_r3126140372
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copyq/package.nix b/pkgs/by-name/co/copyq/package.nix
> @@ -37,27 +38,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    kdePackages.qca
> +    kdePackages.qtkeychain
>    ];
>  
>    cmakeFlags = [
>      (lib.cmakeBool "WITH_QT6" true)
> +    (lib.cmakeBool "WITH_X11" false)
> +    (lib.cmakeFeature "MINIAUDIO_INCLUDE_DIR" "${lib.getDev miniaudio}/include/miniaudio")

nit: while equivalent right now, `miniaudio` could get a seperate `include` output, in which case `getInclude` covers both present and possible future. Also better semantics IMO

```suggestion
    (lib.cmakeFeature "MINIAUDIO_INCLUDE_DIR" "${lib.getInclude miniaudio}/include/miniaudio")
```
