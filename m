From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ubridge: migrate to versionCheckHook, enable structuredAttrs/strictDeps
Date: Mon, 12 Oct 2026 12:22:46 +0000
Message-ID: <573174.patch.41b57f5c6f40@nixpkgs.nixlore.dev>
In-Reply-To: <573174@nixpkgs.nixlore.dev>
References: <573174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573174/commits/41b57f5c6f40cc1c602cdc92aacf5ee004ce59bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubridge/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ub/ubridge/package.nix b/pkgs/by-name/ub/ubridge/package.nix
index 28a3f7f76103..c9c839a5c006 100644
--- a/pkgs/by-name/ub/ubridge/package.nix
+++ b/pkgs/by-name/ub/ubridge/package.nix
@@ -4,14 +4,16 @@
   fetchFromGitHub,
   libpcap,
   nix-update-script,
-  testers,
-  ubridge,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ubridge";
   version = "1.3.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = "ubridge";
@@ -36,13 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = ubridge;
-      command = "ubridge -v";
-    };
-    updateScript = nix-update-script { };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-v";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Bridge for UDP tunnels, Ethernet, TAP, and VMnet interfaces";
