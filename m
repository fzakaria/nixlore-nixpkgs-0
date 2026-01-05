From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flow: fix build with GCC 15
Date: Mon, 05 Jan 2026 14:23:51 +0000
Message-ID: <477168.patch.99404e70a23f@nixpkgs.nixlore.dev>
In-Reply-To: <477168@nixpkgs.nixlore.dev>
References: <477168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477168/commits/99404e70a23f07cdc107c66144ba1ab666fe8e2d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/475479
---
 pkgs/by-name/fl/flow/gcc-15-compat.patch | 12 ++++++++++++
 pkgs/by-name/fl/flow/package.nix         |  5 +++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/fl/flow/gcc-15-compat.patch

diff --git a/pkgs/by-name/fl/flow/gcc-15-compat.patch b/pkgs/by-name/fl/flow/gcc-15-compat.patch
new file mode 100644
index 000000000000..670e4ac0a4cf
--- /dev/null
+++ b/pkgs/by-name/fl/flow/gcc-15-compat.patch
@@ -0,0 +1,12 @@
+diff --git a/src/third-party/fuzzy-path/vendor/MatcherBase.h b/src/third-party/fuzzy-path/vendor/MatcherBase.h
+index fbaabc3d92..57c0c58fb2 100644
+--- a/src/third-party/fuzzy-path/vendor/MatcherBase.h
++++ b/src/third-party/fuzzy-path/vendor/MatcherBase.h
+@@ -1,6 +1,7 @@
+ #pragma once
+ 
+ #include <memory>
++#include <cstdint>
+ #include <string>
+ #include <unordered_map>
+ #include <vector>
diff --git a/pkgs/by-name/fl/flow/package.nix b/pkgs/by-name/fl/flow/package.nix
index ddd421d71fdc..2ba10797e23c 100644
--- a/pkgs/by-name/fl/flow/package.nix
+++ b/pkgs/by-name/fl/flow/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Mqx07dJAYIesp09RmKr74rLKRkG46nHQERhuQ7AyAiM=";
   };
 
+  patches = [
+    # error: 'uint64_t' does not name a type
+    ./gcc-15-compat.patch
+  ];
+
   makeFlags = [ "FLOW_RELEASE=1" ];
 
   strictDeps = true;
