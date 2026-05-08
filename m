From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: rework premium
Date: Fri, 08 May 2026 19:17:42 +0000
Message-ID: <518110.rc3210824698@nixpkgs.nixlore.dev>
In-Reply-To: <518110.rc3210737461@nixpkgs.nixlore.dev>
References: <518110@nixpkgs.nixlore.dev> <518110.rc3210737461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518110#discussion_r3210824698
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -134,8 +147,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # uses for fetching verified server lists (premium functionality).
>    preConfigure = ''
> -    source ${amneziaPremiumConfig}
> +    export DEV_AGW_PUBLIC_KEY="${dev-agw-public-key}"
> +    export DEV_AGW_ENDPOINT="${dev-agw-endpoint}"
> +    export DEV_S3_ENDPOINT="${dev-s3-endpoint}"
> +    export PROD_AGW_PUBLIC_KEY="${prod-agw-public-key}"
> +    export PROD_S3_ENDPOINT="${prod-s3-endpoint}"

Does not work
```
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
[  0%] Built target messages
[  0%] Built target SortFilterProxyModel_autogen_timestamp_deps
[  0%] Running qmlimportscanner for AmneziaVPN
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[  0%] Built target translations
[  0%] Automatic MOC and UIC for target SortFilterProxyModel
[  0%] Built target qt6keychain_autogen_timestamp_deps
[  1%] Automatic MOC and UIC for target qt6keychain
[  1%] Built target qt6keychain_autogen
client/3rd/qtkeychain/qtkeychain/CMakeFiles/qt6keychain.dir/flags.make:6: *** missing separator.  Stop.
make[1]: *** [CMakeFiles/Makefile2:520: client/3rd/qtkeychain/qtkeychain/CMakeFiles/qt6keychain.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  1%] Built target AmneziaVPN_qmlimportscan
[  1%] Built target SortFilterProxyModel_autogen
make: *** [Makefile:136: all] Error 2
error: Cannot build '/nix/store/rfp6kd5nvd7n1q6rq4sk8qkl0n0di0f7-amnezia-vpn-4.8.15.4.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/px8h3h8jypvzr8cyad1ii1idav12w14f-amnezia-vpn-4.8.15.4
```
