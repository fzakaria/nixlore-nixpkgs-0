From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samloader-rs: 2.1.0 -> 2.2.0
Date: Thu, 08 Oct 2026 15:55:36 +0000
Message-ID: <571776.patch.fea92b4b0e07@nixpkgs.nixlore.dev>
In-Reply-To: <571776@nixpkgs.nixlore.dev>
References: <571776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571776/commits/fea92b4b0e07607be911bb5921ac9334d21c5477
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/sa/samloader-rs/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/samloader-rs/package.nix b/pkgs/by-name/sa/samloader-rs/package.nix
index 0369081660e7..dff7ad9fcee1 100644
--- a/pkgs/by-name/sa/samloader-rs/package.nix
+++ b/pkgs/by-name/sa/samloader-rs/package.nix
@@ -3,23 +3,26 @@
   rustPlatform,
   fetchFromGitHub,
   perl,
+  cacert,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "samloader-rs";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "topjohnwu";
     repo = "samloader-rs";
     tag = finalAttrs.version;
-    hash = "sha256-ObqatL1cu45KWQ3nL7lgxHjOpXSVQm6uqjyqSkZWMaA=";
+    hash = "sha256-KexuDojik7AmWzGErKwVoWk97ex0MtXcMoFOpFjg81Q=";
   };
 
-  cargoHash = "sha256-FOoL3D0IaZ+MQKLHv1v0g/FkZQeG5GgR4D7K/Xbx9wU=";
+  cargoHash = "sha256-L3Ysb26pp2HXxIwj58TFBQtWp4K8gzi6C7HMrGjFyIE=";
 
   nativeBuildInputs = [ perl ];
 
+  nativeCheckInputs = [ cacert ];
+
   checkFeatures = [ "mock" ];
 
   passthru.updateScript = nix-update-script { };
