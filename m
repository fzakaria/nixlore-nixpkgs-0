From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 11:44:01 +0000
Message-ID: <458083.rc2494118702@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2493196689@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2493196689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2494118702
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,262 @@
> [...]
>    };
>  
> +  patches = [
> +    ./fix-lv2-include.patch
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    ./fix-audiounit-makefile.patch
> +  ];

it didn't work
```


compile-native:
     [exec] rm -f intel64_libtuxguitar-audiounit-jni.jnilib arm64_libtuxguitar-audiounit-jni.jnilib libtuxgu>
     [exec] g++ -I ../../build-scripts/native-modules/common-include/ -arch x86_64 -framework CoreAudio -fra>
     [exec] make: g++: No such file or directory
     [exec] make: *** [Makefile:14: libtuxguitar-audiounit-jni.jnilib] Error 127
[INFO] ------------------------------------------------------------------------
```


```patch

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index a16090c61e6e..37c0e83b2efb 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./fix-include.patch
-    ./fix-audiounit-makefile.patch
   ];
 
   nativeBuildInputs = [
@@ -86,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    export CXX="$CC"
+
```
