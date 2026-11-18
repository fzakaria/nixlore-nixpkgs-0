From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] stylelint: skip prerelease tags in updateScript
Date: Wed, 18 Nov 2026 17:48:58 +0000
Message-ID: <590011.patch.d971ee06ca27@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/d971ee06ca270750dbb12a90061db2bf88d2f2d3
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update bot proposed 18.0.0-next.0 (https://github.com/NixOS/nixpkgs/pull/577867). Only accept plain release versions.

Assisted-by: Claude Code
---
 pkgs/by-name/st/stylelint/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stylelint/package.nix b/pkgs/by-name/st/stylelint/package.nix
index 5550fdcbe5d0..49dd36c5a3c5 100644
--- a/pkgs/by-name/st/stylelint/package.nix
+++ b/pkgs/by-name/st/stylelint/package.nix
@@ -21,7 +21,10 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # skip prerelease tags such as 18.0.0-next.0
+    extraArgs = [ "--version-regex=^([0-9.]+)$" ];
+  };
 
   meta = {
     description = "Mighty CSS linter that helps you avoid errors and enforce conventions";
