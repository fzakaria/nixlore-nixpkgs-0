From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/77] flutterPackages{,-source}.*: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:48 +0000
Message-ID: <541166.patch.3b75f9ba72d3@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/3b75f9ba72d328bfc3cbc20b476d665c8bd825a1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/update/get-artifact-hashes.nix.in         | 1 -
 .../development/compilers/flutter/update/get-dart-hashes.nix.in | 1 -
 pkgs/development/compilers/flutter/update/update.py             | 2 +-
 3 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
index 8edff6a2e876..b67f45d42bbd 100644
--- a/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
+++ b/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
@@ -21,7 +21,6 @@ let
   systemPlatforms = [
     "x86_64-linux"
     "aarch64-linux"
-    "x86_64-darwin"
     "aarch64-darwin"
   ];
 
diff --git a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
index 0972a3578b52..7b140b1d6d70 100644
--- a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
+++ b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
@@ -9,7 +9,6 @@ let
     {
       x86_64-linux = "linux-x64";
       aarch64-linux = "linux-arm64";
-      x86_64-darwin = "macos-x64";
       aarch64-darwin = "macos-arm64";
     }
     ."@platform@";
diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
index 7a28cc46d949..971af0d17285 100755
--- a/pkgs/development/compilers/flutter/update/update.py
+++ b/pkgs/development/compilers/flutter/update/update.py
@@ -153,7 +153,7 @@ def get_artifact_hashes(flutter_compact_version):
 
 
 def get_dart_hashes(dart_version, channel):
-    platforms = ["x86_64-linux", "aarch64-linux", "x86_64-darwin", "aarch64-darwin"]
+    platforms = ["x86_64-linux", "aarch64-linux", "aarch64-darwin"]
     result_dict = {}
     for platform in platforms:
         code = load_code(
