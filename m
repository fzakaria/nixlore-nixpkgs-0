From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Tue, 22 Sep 2026 05:52:47 +0000
Message-ID: <537028.c5771835773@nixpkgs.nixlore.dev>
In-Reply-To: <537028@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#issuecomment-5771835773
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I reproduce the `isGNU` problem? I tried

```diff
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 092dcb49cc69..088b8963cb23 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -130,9 +130,6 @@ let
         !stdenv.hostPlatform.isDarwin
         && !stdenv.hostPlatform.isAndroid
         && !(stdenv.hostPlatform.useLLVM or false)
-        # Avoids eager evaluation on isGNU up the chain since Meson uses Python
-        # which uses OpenSSL
-        && stdenv.targetPlatform.libc != "picolibc"
         && stdenv.cc.isGNU;

       nativeBuildInputs =
```

with

```console
$ cat p.nix
(import ./. {
  crossSystem = {
    config = "riscv64-none-elf";
    isPicolibc = true;
  };
}).stdenv.cc
$ nix eval -f p.nix
«derivation /nix/store/ap8x6hp1y7qpy6mz3c85paafsvm8kg79-riscv64-none-elf-gcc-wrapper-15.3.0.drv»
```

which seems to work?
