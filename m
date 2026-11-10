From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] lessc: fix updateScript
Date: Tue, 10 Nov 2026 05:35:07 +0000
Message-ID: <585926.patch.7e2f6f175160@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/7e2f6f1751609c25cc49ded17624d8c449e2a709
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/le/lessc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lessc/package.nix b/pkgs/by-name/le/lessc/package.nix
index f21eca2af183..990fa1fa87eb 100644
--- a/pkgs/by-name/le/lessc/package.nix
+++ b/pkgs/by-name/le/lessc/package.nix
@@ -10,7 +10,7 @@
   testers,
   runCommand,
   writeText,
-  nix-update-script,
+  gitUpdater,
   lessc,
 }:
 
@@ -70,7 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+      ignoredVersions = "alpha";
+    };
     plugins = callPackage ./plugins { };
     wrapper = callPackage ./wrapper { };
     withPlugins = fn: lessc.wrapper.override { plugins = fn lessc.plugins; };
