From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2: fix build with abseil-cpp 20260817
Date: Thu, 08 Oct 2026 09:24:06 +0000
Message-ID: <571663.patch.805b6a70d5dd@nixpkgs.nixlore.dev>
In-Reply-To: <571663@nixpkgs.nixlore.dev>
References: <571663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571663/commits/805b6a70d5dd6cc66db68ffcaa3f69f3ed009281
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abseil-cpp is now built as C++20 (the GCC 16 default), so its headers,
pulled in through protobuf, use std::weak_ordering and friends.
icinga2 forces C++17 and doesn't support C++20 yet, so build its
protobuf against abseil-cpp compiled as C++17 instead.
---
 pkgs/by-name/ic/icinga2/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/icinga2/package.nix b/pkgs/by-name/ic/icinga2/package.nix
index 812ba81ee48c..09e26c7f708b 100644
--- a/pkgs/by-name/ic/icinga2/package.nix
+++ b/pkgs/by-name/ic/icinga2/package.nix
@@ -14,6 +14,7 @@
   mariadb-connector-c,
   libpq,
   protobuf,
+  abseil-cpp,
   zlib,
   ctestCheckHook,
   tzdata,
@@ -90,7 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     systemdLibs
   ]
-  ++ lib.optional withOtel protobuf
+  ++ lib.optional withOtel (
+    # icinga2 forces C++17, but abseil-cpp built with C++20 (the GCC 16
+    # default) exposes std::*_ordering in its headers via protobuf.
+    protobuf.override {
+      abseil-cpp = abseil-cpp.override { cxxStandard = "17"; };
+    }
+  )
   ++ lib.optional withPostgresql libpq;
 
   nativeBuildInputs = [
