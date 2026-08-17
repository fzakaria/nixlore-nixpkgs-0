From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix screensharing with useFHSEnv enabled
Date: Mon, 17 Aug 2026 16:59:54 +0000
Message-ID: <553473.rc3797383191@nixpkgs.nixlore.dev>
In-Reply-To: <553473.patch.49145654ab02@nixpkgs.nixlore.dev>
References: <553473@nixpkgs.nixlore.dev> <553473.patch.49145654ab02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553473#discussion_r3797383191
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -238,10 +238,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          ${lib.strings.optionalString enableAutoscroll "--add-flags \"--enable-blink-features=MiddleClickAutoscroll\""} \
>          --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> -        ${
> -          lib.strings.optionalString (!useFHSEnv)
> -            "--prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}:$out/opt/${binaryName}:${addDriverRunpath.driverLink}/lib"
> -        } \
> +        ${lib.strings.optionalString (!useFHSEnv) "--prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}"} \
> +        --prefix LD_LIBRARY_PATH : $out/opt/${binaryName}:${addDriverRunpath.driverLink}/lib \

This changes the order in `$LD_LIBRARY_PATH` slightly. If we want to keep the same order use

```suggestion
        --prefix LD_LIBRARY_PATH : $out/opt/${binaryName}:${addDriverRunpath.driverLink}/lib \
        ${lib.strings.optionalString (!useFHSEnv) "--prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}"} \
```
