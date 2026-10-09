From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "pnpm_12: 12.3.4 -> 12.9.0"
Date: Fri, 09 Oct 2026 17:46:17 +0000
Message-ID: <572199.patch.0483569cff55@nixpkgs.nixlore.dev>
In-Reply-To: <572199@nixpkgs.nixlore.dev>
References: <572199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572199/commits/0483569cff553e54a26aba2119f054e0af8d2e5d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix      | 6 +++---
 pkgs/development/tools/pnpm/generic-rust.nix | 6 ------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 6789c094cf3c..2f1e42419e25 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -53,9 +53,9 @@ let
       hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
     };
     "12" = {
-      version = "12.9.0";
-      srcHash = "sha256-lcs9nh9GIKfy5QYabUCj/pIpePAjLeeKBlu4UKm8zgM=";
-      cargoHash = "sha256-NGefDu4dGMC2RGrTPeYBuRrG+Gb8jnx9+SbyK8WPd9E=";
+      version = "12.3.4";
+      srcHash = "sha256-EAF5ZeABBX4Wdn08OVria9zKcTIJ8i9EIjb9gsaCAo4=";
+      cargoHash = "sha256-I54W1Ig6mn3/BsBiL5qc8aUZmSY2IGEY2QSXG0V1W1w=";
     };
   };
 
diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
index d7379ed8cf31..da1849cec8fa 100644
--- a/pkgs/development/tools/pnpm/generic-rust.nix
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -34,12 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
 
-  postPatch = ''
-    # upstream duplicates some sources in .cargo/config.toml
-    # that's also defined in Cargo.toml, cargo fails with duplicate definitions
-    sed -i '/# >>> pnpm-managed cargo sources >>>/,/# <<< pnpm-managed cargo sources <<</d' .cargo/config.toml
-  '';
-
   cargoBuildFlags = [
     "--bin=pnpm"
   ];
