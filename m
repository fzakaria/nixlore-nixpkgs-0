From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurite: Fix Darwin builds. Switch from rec to finalAttrs.
Date: Tue, 07 Oct 2025 23:33:05 +0000
Message-ID: <449711.patch.0db8c73cf6d1@nixpkgs.nixlore.dev>
In-Reply-To: <449711@nixpkgs.nixlore.dev>
References: <449711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449711/commits/0db8c73cf6d106c54467c76dd071d99d656327aa
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index 5ad12be555d8..1069a16f4b13 100644
--- a/pkgs/by-name/az/azurite/package.nix
+++ b/pkgs/by-name/az/azurite/package.nix
@@ -1,21 +1,22 @@
 {
   lib,
+  stdenv,
   buildNpmPackage,
+  clang_20,
   fetchFromGitHub,
-  stdenv,
   libsecret,
+  nodejs,
   pkg-config,
-  python3,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "azurite";
   version = "3.35.0";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "Azurite";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-sVYiHQJ3nR5vM+oPAHzr/MjuNBMY14afqCHpw32WCiQ=";
   };
 
@@ -23,18 +24,21 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    python3
-  ];
+    nodejs.python
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ clang_20 ]; # clang_21 breaks @vscode/vsce's optional dependency keytar
+
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libsecret
   ];
 
   meta = {
-    description = "Open source Azure Storage API compatible server";
+    description = "Lightweight server clone of Azure Storage that simulates most of the commands supported by it with minimal dependencies";
     homepage = "https://github.com/Azure/Azurite";
-    changelog = "https://github.com/Azure/Azurite/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ danielalvsaaker ];
     mainProgram = "azurite";
+    maintainers = with lib.maintainers; [
+      danielalvsaaker
+    ];
   };
-}
+})
