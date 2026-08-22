From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: add riscv64-linux support
Date: Sat, 22 Aug 2026 10:08:37 +0000
Message-ID: <555348.patch.0860573968a4@nixpkgs.nixlore.dev>
In-Reply-To: <555348@nixpkgs.nixlore.dev>
References: <555348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555348/commits/0860573968a4bd118200317e7b154a8765816167
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/discourse/default.nix | 13 ++++++++++++-
 pkgs/servers/web-apps/discourse/update.py   |  2 +-
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index b66d9ddfa942..9de105ed2b66 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -182,6 +182,7 @@ let
       # these hashes are auto-updated by update.py
       dart-x64-hash = "sha256-2rnqNeEr8PFMuFa4IhutxxXui1dCw3XQVqCV5ZwsUR8=";
       dart-arm64-hash = "sha256-8sgc9IaeWSRnURFtMuSOqnKACkDc5WynmLIboYWwoSM=";
+      dart-riscv64-hash = "sha256-9amKnAuuAQcKTQT2DGnl9r64g7ATY9GCvZUvY9pzEIM=";
     in
     bundlerEnv rec {
       name = "discourse-ruby-env-${version}";
@@ -190,7 +191,12 @@ let
       gemset = import (gemdir + "/gemset.nix") src;
       passthru = {
         # these MUST be passthru'd for update.py to function correctly (to update dart-dart-x64-hash and dart-arm64-hash)
-        inherit dart-x64-hash dart-arm64-hash gemset;
+        inherit
+          dart-x64-hash
+          dart-arm64-hash
+          dart-riscv64-hash
+          gemset
+          ;
       };
       gemConfig = defaultGemConfig // {
         mini_racer = attrs: {
@@ -310,6 +316,8 @@ let
                   "linux-x64"
                 else if stdenv.system == "aarch64-linux" then
                   "linux-arm64"
+                else if stdenv.system == "riscv64-linux" then
+                  "linux-riscv64"
                 else
                   "unsupported-system-triple-download-will-fail";
               hash =
@@ -317,6 +325,8 @@ let
                   dart-x64-hash
                 else if stdenv.system == "aarch64-linux" then
                   dart-arm64-hash
+                else if stdenv.system == "riscv64-linux" then
+                  dart-riscv64-hash
                 else
                   "unsupported-system";
             in
@@ -592,6 +602,7 @@ let
       platforms = [
         "x86_64-linux"
         "aarch64-linux"
+        "riscv64-linux"
       ];
       maintainers = with lib.maintainers; [
         leona
diff --git a/pkgs/servers/web-apps/discourse/update.py b/pkgs/servers/web-apps/discourse/update.py
index 6a1fa3f64b9a..daa86a1f3136 100755
--- a/pkgs/servers/web-apps/discourse/update.py
+++ b/pkgs/servers/web-apps/discourse/update.py
@@ -279,7 +279,7 @@ def update(rev):
     # update the sass-embedded override
     # must run *after* the gemfile update!
     dart_sass_ver = _nix_eval('discourse.rubyEnv.gemset.sass-embedded.version')
-    for platform in ["x64", "arm64"]:
+    for platform in ["x64", "arm64", "riscv64"]:
         prev_hash = _nix_eval(f'discourse.rubyEnv.dart-{platform}-hash')
         new_hash = subprocess.check_output([
             "nurl",
