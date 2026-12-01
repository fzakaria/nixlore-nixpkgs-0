From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kanidm-provision: 1.3.0 -> 1.4.0
Date: Tue, 01 Dec 2026 20:18:39 +0000
Message-ID: <596244.patch.ffa1ea7928f0@nixpkgs.nixlore.dev>
In-Reply-To: <596244@nixpkgs.nixlore.dev>
References: <596244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596244/commits/ffa1ea7928f0ec3f7b8f00a3ddc10f85dfbfbbbf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oddlama/kanidm-provision/compare/v1.3.0...v1.4.0
---
 pkgs/by-name/ka/kanidm-provision/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kanidm-provision/package.nix b/pkgs/by-name/ka/kanidm-provision/package.nix
index 7e90468dac00..258d10a9d84f 100644
--- a/pkgs/by-name/ka/kanidm-provision/package.nix
+++ b/pkgs/by-name/ka/kanidm-provision/package.nix
@@ -9,15 +9,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanidm-provision";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "oddlama";
     repo = "kanidm-provision";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m3bF4wFPVRc2E+E/pZc3js9T4rYbTejo/FFpysytWKw=";
+    hash = "sha256-sFbgvsYkffwSegG/O4bK/bF8CMRif72/yMHWmP8GT4k=";
   };
 
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 1.3.0 ${finalAttrs.version}
+  '';
+
   cargoHash = "sha256-dPTrIc/hTbMlFDXYMk/dTjqaNECazldfW43egDOwyLM=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
