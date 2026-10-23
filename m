From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.cmake: use patchelf 0.15.2 to fix bundled ninja
Date: Fri, 23 Oct 2026 16:57:24 +0000
Message-ID: <577949.patch.a5a6ed318377@nixpkgs.nixlore.dev>
In-Reply-To: <577949@nixpkgs.nixlore.dev>
References: <577949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577949/commits/a5a6ed318377d5626871844cfccc18fb13f5bc70
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode 2 (DeepSeek V4.1 Flash Free)
---
 pkgs/development/mobile/androidenv/cmake.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/cmake.nix b/pkgs/development/mobile/androidenv/cmake.nix
index d5f54ac4d102..1c2c7a8cb436 100644
--- a/pkgs/development/mobile/androidenv/cmake.nix
+++ b/pkgs/development/mobile/androidenv/cmake.nix
@@ -5,6 +5,8 @@
   os,
   arch,
   autoPatchelfHook,
+  fetchurl,
+  patchelf,
   pkgs,
   stdenv,
   meta,
@@ -12,7 +14,21 @@
 
 deployAndroidPackage {
   inherit package os arch;
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    # patchelf 0.19.2 corrupts the bundled ninja binary (NixOS/nixpkgs#577387).
+    # FIXME: drop this override once a patchelf release contains
+    # https://github.com/NixOS/patchelf/pull/672.
+    (patchelf.overrideAttrs (
+      finalAttrs: _: {
+        version = "0.15.2";
+        src = fetchurl {
+          url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+          hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+        };
+      }
+    ))
+    autoPatchelfHook
+  ];
   buildInputs = lib.optionals (os == "linux") [
     pkgs.stdenv.cc.libc
     pkgs.stdenv.cc.cc
