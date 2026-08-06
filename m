From: "Sanfer" <sanferdsouza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nordvpn: fix nix-update support
Date: Thu, 06 Aug 2026 07:23:46 +0000
Message-ID: <549793.patch.3ea128268247@nixpkgs.nixlore.dev>
In-Reply-To: <549793@nixpkgs.nixlore.dev>
References: <549793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549793/commits/3ea128268247927090bf714acd60743893c86b07
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- expose top-level src so nix-update can find update url
- pass --subpackage flags

to fix `nix-update nordvpn` so that it updates both cli and gui

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/no/nordvpn/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
index 6cce9835c4db..63009de02a0d 100644
--- a/pkgs/by-name/no/nordvpn/package.nix
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -38,6 +38,7 @@ in
 symlinkJoin {
   pname = "nordvpn";
   inherit version;
+  inherit (common) src;
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -50,7 +51,14 @@ symlinkJoin {
   passthru = {
     cli = callPackage ./cli.nix common;
     gui = callPackage ./gui.nix common;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "cli"
+        "--subpackage"
+        "gui"
+      ];
+    };
   };
 
   meta = common.meta // {
