From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] toml11: 3.7.1 -> 4.4.0
Date: Sat, 13 Sep 2025 17:30:24 +0000
Message-ID: <442682.patch.ad17bca8b763@nixpkgs.nixlore.dev>
In-Reply-To: <442682@nixpkgs.nixlore.dev>
References: <442682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442682/commits/ad17bca8b763b9a649b502dfe2b40589589d42bf
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major bump, see https://github.com/ToruNiina/toml11/releases/tag/v4.4.0
for the current release notes

This also enables the upstream unit tests.

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/to/toml11/package.nix | 42 ++++++++++++++++--------------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
index da90f7ab1265..df5b4253b90f 100644
--- a/pkgs/by-name/to/toml11/package.nix
+++ b/pkgs/by-name/to/toml11/package.nix
@@ -7,41 +7,45 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "toml11";
-  version = "3.7.1";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "ToruNiina";
     repo = "toml11";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-HnhXBvIjo1JXhp+hUQvjs83t5IBVbNN6o3ZGhB4WESQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NnM+I43UVcd72Y9h+ysAAc7s5gZ78mjVwIMReTJ7G5M=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
     cmake
   ];
+  cmakeFlags = [
+    (lib.cmakeBool "TOML11_BUILD_TOML_TESTS" true)
+  ];
+  doCheck = true;
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/ToruNiina/toml11/blob/${finalAttrs.src.tag}/docs/content.en/docs/changelog/_index.md";
     homepage = "https://github.com/ToruNiina/toml11";
     description = "TOML for Modern C++";
     longDescription = ''
       toml11 is a C++11 (or later) header-only toml parser/encoder depending
       only on C++ standard library.
 
-      - It is compatible to the latest version of TOML v1.0.0.
-      - It is one of the most TOML standard compliant libraries, tested with
-        the language agnostic test suite for TOML parsers by BurntSushi.
-      - It shows highly informative error messages.
-      - It has configurable container. You can use any random-access containers
-        and key-value maps as backend containers.
-      - It optionally preserves comments without any overhead.
-      - It has configurable serializer that supports comments, inline tables,
-        literal strings and multiline strings.
-      - It supports user-defined type conversion from/into toml values.
-      - It correctly handles UTF-8 sequences, with or without BOM, both on posix
-        and Windows.
+      - It complies with the latest TOML language specification.
+      - It passes all the standard TOML language test cases.
+      - It supports new features merged into the upcoming TOML version (v1.1.0).
+      - It provides clear error messages, including the location of the error.
+      - It parses and retains comments, associating them with corresponding values.
+      - It maintains formatting information such as hex integers and considers these during serialization.
+      - It provides exception-less parse function.
+      - It supports complex type conversions from TOML values.
+      - It allows customization of the types stored in toml::value.
+      - It provides some extensions not present in the TOML language standard.
     '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.unix ++ platforms.windows;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.cobalt ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
