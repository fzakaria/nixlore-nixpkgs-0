From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ubridge: enable unit tests, add NixOS test
Date: Mon, 12 Oct 2026 12:22:47 +0000
Message-ID: <573174.patch.8165e0818567@nixpkgs.nixlore.dev>
In-Reply-To: <573174@nixpkgs.nixlore.dev>
References: <573174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573174/commits/8165e0818567554c25413744181451ccdd6cc408
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubridge/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ub/ubridge/package.nix b/pkgs/by-name/ub/ubridge/package.nix
index c9c839a5c006..a1670a5c74ac 100644
--- a/pkgs/by-name/ub/ubridge/package.nix
+++ b/pkgs/by-name/ub/ubridge/package.nix
@@ -1,9 +1,12 @@
 {
   lib,
   stdenv,
+  criterion,
   fetchFromGitHub,
   libpcap,
   nix-update-script,
+  nixosTests,
+  pkg-config,
   versionCheckHook,
 }:
 
@@ -38,11 +41,19 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doCheck = true;
+  nativeCheckInputs = [ pkg-config ];
+  checkInputs = [ criterion ];
+  checkTarget = "test";
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
   versionCheckProgramArg = "-v";
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.nixos = nixosTests.gns3-server;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Bridge for UDP tunnels, Ethernet, TAP, and VMnet interfaces";
