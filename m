From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: use buildGo125Module
Date: Mon, 23 Mar 2026 10:24:03 +0000
Message-ID: <502502.patch.4b420e3a4f3c@nixpkgs.nixlore.dev>
In-Reply-To: <502502@nixpkgs.nixlore.dev>
References: <502502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502502/commits/4b420e3a4f3cf9fd4b985146016e80acc46b40c0
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index d0428a66e208..1221a3f558f0 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -3,7 +3,7 @@
   lib,
   nixosTests,
   nix-update-script,
-  buildGoModule,
+  buildGo125Module,
   fetchFromGitHub,
   installShellFiles,
   pkg-config,
@@ -65,7 +65,9 @@ let
   };
   component = availableComponents.${componentName};
 in
-buildGoModule (finalAttrs: {
+# Vendored gvisor has a build-tag conflict with Go 1.26 (netbirdio/netbird#5290).
+# TODO: revert to 'buildGoModule' when a release includes netbirdio/netbird#5447.
+buildGo125Module (finalAttrs: {
   pname = "netbird-${componentName}";
   version = "0.65.3";
 
