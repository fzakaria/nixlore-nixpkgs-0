From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: no separateDebugInfo for hosts without a platform
Date: Wed, 01 Jul 2026 12:35:05 +0000
Message-ID: <537404.patch.a2d164675f10@nixpkgs.nixlore.dev>
In-Reply-To: <537404@nixpkgs.nixlore.dev>
References: <537404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537404/commits/a2d164675f107c8cae7f4ddfc78372634117428b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get pkgsCross working for `xtensa-esp-elf`—which uses picolibc, which
uses Meson, which depends on Python, which pulls in OpenSSL—& we need to
avoid stdenv.cc.isGNU being called as an eager evaluation causing an
cycle at gcc*. This covers bare-metal devices since they don’t have a
platform.
---
 pkgs/development/libraries/openssl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 12f1e353f510..f61e3dd75996 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -127,7 +127,8 @@ let
       ++ lib.optional static "etc";
       setOutputFlags = false;
       separateDebugInfo =
-        !stdenv.hostPlatform.isDarwin
+        !stdenv.hostPlatform.isNone
+        && !stdenv.hostPlatform.isDarwin
         && !stdenv.hostPlatform.isAndroid
         && !(stdenv.hostPlatform.useLLVM or false)
         && stdenv.cc.isGNU;
