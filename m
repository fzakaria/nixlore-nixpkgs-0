From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monado: backport cylinder aspect ratio fix
Date: Fri, 13 Mar 2026 15:48:47 +0000
Message-ID: <499595.patch.bf3df408730d@nixpkgs.nixlore.dev>
In-Reply-To: <499595@nixpkgs.nixlore.dev>
References: <499595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499595/commits/bf3df408730d552119b8b3407818fef4ef307adc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves issues with wayvr
See https://github.com/NixOS/nixpkgs/pull/489154#issuecomment-4018732528

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit ab1436b980e30e768eb8fc386c978ee49e7c9247)
---
 pkgs/by-name/mo/monado/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index cb8e3fd687fb..91a11f7a776e 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   writeText,
   bluez,
   cjson,
@@ -75,6 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hUSm76PV+FhvzhiYMUbGcNDQMK1TZCPYh1PNADJmdSU=";
   };
 
+  patches = [
+    # Resolves issues with wayvr
+    # See https://github.com/NixOS/nixpkgs/pull/489154#issuecomment-4018732528
+    (fetchpatch {
+      name = "monado-cylinder-aspectRatio.patch";
+      url = "https://gitlab.freedesktop.org/monado/monado/-/commit/69834fe93b84640170f8efa54b4700e5e0dc03c1.diff";
+      hash = "sha256-6lD4j7CMQk52btfxD8hOm0GWZaOxSgc1jel9hyXqktA=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     doxygen
