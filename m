From: "wrench-exile-legacy" <user@wrench-exile-legacy.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mailspring: add updateScript
Date: Thu, 17 Sep 2026 13:13:25 +0000
Message-ID: <564210.patch.13c22b40ddcc@nixpkgs.nixlore.dev>
In-Reply-To: <564210@nixpkgs.nixlore.dev>
References: <564210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564210/commits/13c22b40ddcce72c5d0b78677af3713a2e25b3d6
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailspring/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index aaf801737c7d..0ac6ee16af2c 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -4,6 +4,7 @@
   buildNpmPackage,
   callPackage,
   fetchFromGitHub,
+  nix-update-script,
 
   actool,
   makeBinaryWrapper,
@@ -162,6 +163,13 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    inherit mailspring-app;
+    updateScript = nix-update-script {
+      extraArgs = [ "--subpackage=mailspring-app" ];
+    };
+  };
+
   meta = {
     description = "Beautiful, fast and maintained fork of Nylas Mail by one of the original authors";
     downloadPage = "https://github.com/Foundry376/Mailspring/releases";
