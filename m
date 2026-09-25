From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_12: 12.3.4 -> 12.9.0
Date: Fri, 25 Sep 2026 13:30:04 +0000
Message-ID: <566850.patch.214068de1f05@nixpkgs.nixlore.dev>
In-Reply-To: <566850@nixpkgs.nixlore.dev>
References: <566850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566850/commits/214068de1f050f96e947f508135eb67589d67185
X-GitHub-Login: Scrumplex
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
---
 pkgs/development/tools/pnpm/default.nix      | 6 +++---
 pkgs/development/tools/pnpm/generic-rust.nix | 6 ++++++
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 2f1e42419e25..6789c094cf3c 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -53,9 +53,9 @@ let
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
index e0fc23def387..97338a80de6c 100644
--- a/pkgs/development/tools/pnpm/generic-rust.nix
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -34,6 +34,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
