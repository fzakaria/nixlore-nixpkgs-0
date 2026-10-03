From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_12: 12.3.4 -> 12.9.0
Date: Sat, 03 Oct 2026 11:53:26 +0000
Message-ID: <569773.patch.cad5641946de@nixpkgs.nixlore.dev>
In-Reply-To: <569773@nixpkgs.nixlore.dev>
References: <569773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569773/commits/cad5641946de022699a23f8337887ab94c9cbb25
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/pnpm/pnpm/releases/tag/v12.4.0
- https://github.com/pnpm/pnpm/releases/tag/v12.4.1
- https://github.com/pnpm/pnpm/releases/tag/v12.4.2
- https://github.com/pnpm/pnpm/releases/tag/v12.5.0
- https://github.com/pnpm/pnpm/releases/tag/v12.5.1
- https://github.com/pnpm/pnpm/releases/tag/v12.6.0
- https://github.com/pnpm/pnpm/releases/tag/v12.7.0
- https://github.com/pnpm/pnpm/releases/tag/v12.8.0
- https://github.com/pnpm/pnpm/releases/tag/v12.8.1
- https://github.com/pnpm/pnpm/releases/tag/v12.8.2
- https://github.com/pnpm/pnpm/releases/tag/v12.9.0

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 214068de1f050f96e947f508135eb67589d67185)
---
 pkgs/development/tools/pnpm/default.nix      | 6 +++---
 pkgs/development/tools/pnpm/generic-rust.nix | 6 ++++++
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 6c3f27c7294c..f1ef44c7924a 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -91,9 +91,9 @@ let
       hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
     };
     "12" = {
-      version = "12.3.4";
-      srcHash = "sha256-EAF5ZeABBX4Wdn08OVria9zKcTIJ8i9EIjb9gsaCAo4=";
-      cargoHash = "sha256-I54W1Ig6mn3/BsBiL5qc8aUZmSY2IGEY2QSXG0V1W1w=";
+      version = "12.9.0";
+      srcHash = "sha256-lcs9nh9GIKfy5QYabUCj/pIpePAjLeeKBlu4UKm8zgM=";
+      cargoHash = "sha256-NGefDu4dGMC2RGrTPeYBuRrG+Gb8jnx9+SbyK8WPd9E=";
     };
   };
 
diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
index 48870af49b05..dcf236cf9230 100644
--- a/pkgs/development/tools/pnpm/generic-rust.nix
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -34,6 +34,12 @@ rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
 
+  postPatch = ''
+    # upstream duplicates some sources in .cargo/config.toml
+    # that's also defined in Cargo.toml, cargo fails with duplicate definitions
+    sed -i '/# >>> pnpm-managed cargo sources >>>/,/# <<< pnpm-managed cargo sources <<</d' .cargo/config.toml
+  '';
+
   cargoBuildFlags = [
     "--bin=pnpm"
   ];
