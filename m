From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: unstable-2024-09-20 -> 0.20250818.0
Date: Thu, 25 Sep 2025 06:53:34 +0000
Message-ID: <445812.rc2377942114@nixpkgs.nixlore.dev>
In-Reply-To: <445812.patch.5c00e92a5965@nixpkgs.nixlore.dev>
References: <445812@nixpkgs.nixlore.dev> <445812.patch.5c00e92a5965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445812#discussion_r2377942114
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
> @@ -59,13 +59,10 @@ buildGoModule {
>  
>      mkdir -p $bin/bin $dev $out/lib
>  
> -    mv tool/bssl $bin/bin
> +    install -Dm755 bssl -t $bin/bin
> +    install -Dm644 libssl.a libcrypto.a libdecrepit.a -t $out/lib

```suggestion
    install -Dm644 {libboringssl_gtest,libcrypto,libdecrepit,libpki,libssl,libtest_support_lib}.a -t $out/lib
```
right?
```
drwxr-xr-x  5 nixbld nixbld      4096 Sep 25 01:28 .
drwxr-xr-x 19 nixbld nixbld      4096 Sep 25 01:25 ..
-rw-r--r--  1 nixbld nixbld    690984 Sep 25 01:28 .ninja_deps
-rw-r--r--  1 nixbld nixbld     63609 Sep 25 01:28 .ninja_log
-rw-r--r--  1 nixbld nixbld     24136 Sep 25 01:25 CMakeCache.txt
drwxr-xr-x 20 nixbld nixbld      4096 Sep 25 01:25 CMakeFiles
-rw-r--r--  1 nixbld nixbld       271 Sep 25 01:25 CTestTestfile.cmake
-r--r--r--  1 nixbld nixbld      2678 Sep 25 01:25 DartConfiguration.tcl
drwxr-xr-x  3 nixbld nixbld      4096 Sep 25 01:25 Testing
-rwxr-xr-x  1 nixbld nixbld  26885664 Sep 25 01:27 bssl
-rw-r--r--  1 nixbld nixbld    626326 Sep 25 01:25 build.ninja
-rw-r--r--  1 nixbld nixbld      7877 Sep 25 01:25 cmake_install.cmake
-rwxr-xr-x  1 nixbld nixbld 113294728 Sep 25 01:28 crypto_test
-rwxr-xr-x  1 nixbld nixbld  18038584 Sep 25 01:27 decrepit_test
-rw-r--r--  1 nixbld nixbld   9916356 Sep 25 01:26 libboringssl_gtest.a
-rw-r--r--  1 nixbld nixbld  19868201 Sep 25 01:26 libcrypto.a
-rw-r--r--  1 nixbld nixbld    613602 Sep 25 01:26 libdecrepit.a
-rw-r--r--  1 nixbld nixbld  11548734 Sep 25 01:26 libpki.a
-rw-r--r--  1 nixbld nixbld  17421201 Sep 25 01:26 libssl.a
-rw-r--r--  1 nixbld nixbld   2673018 Sep 25 01:26 libtest_support_lib.a
-rwxr-xr-x  1 nixbld nixbld  83335584 Sep 25 01:27 pki_test
drwxr-xr-x  3 nixbld nixbld      4096 Sep 25 01:25 ssl
-rwxr-xr-x  1 nixbld nixbld  53865224 Sep 25 01:28 ssl_test
-rwxr-xr-x  1 nixbld nixbld   8150984 Sep 25 01:27 test_fips
-rwxr-xr-x  1 nixbld nixbld  14677640 Sep 25 01:27 urandom_test
```
