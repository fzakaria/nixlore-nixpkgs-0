From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-rs: add gpuCheck
Date: Thu, 29 Jan 2026 08:22:21 +0000
Message-ID: <484991.patch.987b8f46d79d@nixpkgs.nixlore.dev>
In-Reply-To: <484991@nixpkgs.nixlore.dev>
References: <484991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484991/commits/987b8f46d79d4717101445c816b59c138d418819
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow to partially test mistral-rs on a physical GPU
---
 pkgs/by-name/mi/mistral-rs/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
index fb562cfe9ac5..326297d37361 100644
--- a/pkgs/by-name/mi/mistral-rs/package.nix
+++ b/pkgs/by-name/mi/mistral-rs/package.nix
@@ -20,7 +20,6 @@
 
   versionCheckHook,
 
-  testers,
   mistral-rs,
   nix-update-script,
 
@@ -204,6 +203,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
         mistral-rs.override { acceleration = "metal"; }
       );
     };
+
+    gpuCheck = finalAttrs.passthru.tests.withCuda.overrideAttrs {
+      requiredSystemFeatures = [ "cuda" ];
+
+      # Run GPU tests
+      cargoCheckFeatures = [ "cuda" ];
+
+      # Ensure that `mistralrs --version` succeeds
+      doInstallCheck = true;
+    };
+
     updateScript = nix-update-script { };
   };
 
