From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dovi-tool: fix `updateScript`
Date: Wed, 15 Jul 2026 07:02:56 +0000
Message-ID: <542114.patch.202d59a50e58@nixpkgs.nixlore.dev>
In-Reply-To: <542114@nixpkgs.nixlore.dev>
References: <542114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542114/commits/202d59a50e585a591922bf7d5c0c7508c6e6477f
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore libdovi releases (which are tagged in the same repo).
---
 pkgs/by-name/do/dovi-tool/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dovi-tool/package.nix b/pkgs/by-name/do/dovi-tool/package.nix
index 9f0285e6bc5b..46f6907549b1 100644
--- a/pkgs/by-name/do/dovi-tool/package.nix
+++ b/pkgs/by-name/do/dovi-tool/package.nix
@@ -54,7 +54,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/dovi_tool";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(?!libdovi-)(.*)$"
+    ];
+  };
 
   meta = {
     description = "CLI tool combining multiple utilities for working with Dolby Vision";
