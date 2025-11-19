From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] veloren: filter output binaries
Date: Wed, 19 Nov 2025 15:12:35 +0000
Message-ID: <463209.patch.88578a448a65@nixpkgs.nixlore.dev>
In-Reply-To: <463209@nixpkgs.nixlore.dev>
References: <463209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463209/commits/88578a448a65bfe5dd33f9f3f9133bc8fc77a48f
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this ensures we're just building veloren-server-cli and veloren-voxygen

previously $out/bin also contained find_unused , img_export and  names_to_json
---
 pkgs/by-name/ve/veloren/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 16bc246772a1..127f95bbdba4 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -72,6 +72,12 @@ rustPlatform.buildRustPackage {
 
   buildNoDefaultFeatures = true;
   buildFeatures = [ "default-publish" ];
+  cargoBuildFlags = [
+    "--bin"
+    "veloren-voxygen"
+    "--bin"
+    "veloren-server-cli"
+  ];
 
   env = {
     # Enable unstable features, see https://gitlab.com/veloren/veloren/-/issues/264
