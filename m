From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add configure target for aarch64
Date: Fri, 16 Oct 2026 12:14:37 +0000
Message-ID: <574615.c6215277686@nixpkgs.nixlore.dev>
In-Reply-To: <574615@nixpkgs.nixlore.dev>
References: <574615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574615#issuecomment-6215277686
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for bringing this up! Aarch64 also supports a big endian target, which can't be used in this case. While there, we can set these cross-compile settings for more architectures. I'd like to change this to something like this:

```diff
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index cc8cd15dd95e..17e17e569d09 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -169,8 +169,20 @@ let
           else if stdenv.hostPlatform.isLinux then
             if stdenv.hostPlatform.isx86_64 then
               "./Configure linux-x86_64"
-            else if stdenv.hostPlatform.isAarch64 then
+            else if stdenv.hostPlatform.isx86_32 then
+              "./Configure linux-x86"
+            else if stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLittleEndian then
               "./Configure linux-aarch64"
+            else if stdenv.hostPlatform.isAarch32 then
+              "./Configure linux-armv4"
+            else if stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian then
+              "./Configure linux-ppc64le"
+            else if stdenv.hostPlatform.isS390x then
+              "./Configure linux64-s390x"
+            else if stdenv.hostPlatform.isLoongArch64 then
+              "./Configure linux64-loongarch64"
+            else if stdenv.hostPlatform.isAlpha then
+              "./Configure linux-alpha-gcc"
             else if stdenv.hostPlatform.isMicroBlaze then
               "./Configure linux-latomic"
             else if stdenv.hostPlatform.isMips32 then
```
