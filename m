From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvaf: 24.0.1 -> 24.0.2
Date: Fri, 20 Nov 2026 09:26:54 +0000
Message-ID: <590780.patch.5ff388fe1d56@nixpkgs.nixlore.dev>
In-Reply-To: <590780@nixpkgs.nixlore.dev>
References: <590780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590780/commits/5ff388fe1d56576902d467bc057127df92573430
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix updateScript
---
 pkgs/by-name/op/openvaf/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openvaf/package.nix b/pkgs/by-name/op/openvaf/package.nix
index 4445078844ab..5eed8cc47f9f 100644
--- a/pkgs/by-name/op/openvaf/package.nix
+++ b/pkgs/by-name/op/openvaf/package.nix
@@ -8,14 +8,14 @@
 
 rustPlatform.buildRustPackage.override { inherit (llvmPackages) stdenv; } (finalAttrs: {
   pname = "openvaf";
-  version = "24.0.1";
+  version = "24.0.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "OpenVAF";
     repo = "OpenVAF-Reloaded";
     rev = "v${finalAttrs.version}mob";
-    hash = "sha256-wZMZpg4X7yRVssGv8U6dupawTtzs7CLbYhaMBlxxBKo=";
+    hash = "sha256-XTfi2hxPLT3tWdudrKOJ5VnvyUTfACirMgItmxJ9yjo=";
   };
 
   cargoHash = "sha256-+jvaiBCmjd3RrlES+Sc1SskEMOtO1ykOdInMTH/Gazo=";
@@ -44,7 +44,12 @@ rustPlatform.buildRustPackage.override { inherit (llvmPackages) stdenv; } (final
     "zerocallusedregs"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)mob$"
+    ];
+  };
 
   meta = {
     description = "Verilog-A compiler";
