From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iloader: add nix-update-script for auto update
Date: Sat, 24 Oct 2026 17:15:16 +0000
Message-ID: <578392.patch.c86195499f08@nixpkgs.nixlore.dev>
In-Reply-To: <578392@nixpkgs.nixlore.dev>
References: <578392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578392/commits/c86195499f086b42c9a1105c7ef7b90b69da9cd7
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/iloader/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/il/iloader/package.nix b/pkgs/by-name/il/iloader/package.nix
index 20755b0c8f8f..819be72e930c 100644
--- a/pkgs/by-name/il/iloader/package.nix
+++ b/pkgs/by-name/il/iloader/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 
   rustPlatform,
   nodejs,
@@ -112,6 +113,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper $out/Applications/iloader.app/Contents/MacOS/iloader $out/bin/iloader
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "nodeModules"
+    ];
+  };
+
   meta = {
     changelog = "https://github.com/nab138/iloader/releases/tag/v${finalAttrs.version}";
     description = "User friendly sideloader";
