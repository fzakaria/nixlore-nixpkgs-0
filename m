From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonshine: 0.19.2 -> 0.20.0
Date: Wed, 02 Dec 2026 01:40:19 +0000
Message-ID: <596370.patch.d434e6de9ad2@nixpkgs.nixlore.dev>
In-Reply-To: <596370@nixpkgs.nixlore.dev>
References: <596370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596370/commits/d434e6de9ad2685a1794cccabc0f2d323d28e16c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hgaiser/moonshine/compare/v0.19.2...v0.20.0

Changelog: https://github.com/hgaiser/moonshine/releases/tag/v0.20.0
---
 .../modules/services/networking/moonshine.nix |  5 +++++
 pkgs/by-name/mo/moonshine/package.nix         | 20 +++++++++++++++----
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
index b1a53fdca3e4..057f172a1499 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -115,6 +115,10 @@ in
         assertion = lib.hasAttr cfg.user config.users.users;
         message = "services.moonshine.user refers to undeclared user '${cfg.user}'.";
       }
+      {
+        assertion = config.security.allowUserNamespaces;
+        message = "moonshine requires unprivileged user namespaces for bubblewrap.";
+      }
     ];
 
     boot.kernelModules = [
@@ -138,6 +142,7 @@ in
       ];
       allowedUDPPorts = [
         5353 # moonshine has an embedded mDNS responder that does not conflict with avahi
+        47990 # browser streaming
         (cfg.settings.stream.video.port or 47998)
         (cfg.settings.stream.control.port or 47999)
         (cfg.settings.stream.audio.port or 48000)
diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index 9b2fe2f2be1c..5d447ac0940a 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -2,6 +2,7 @@
   _experimental-update-script-combinators,
   aws-lc,
   bash,
+  bubblewrap,
   cmake,
   fetchFromGitHub,
   lib,
@@ -95,24 +96,29 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonshine";
-  version = "0.19.2";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "hgaiser";
     repo = "moonshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/oF/aM8/NPHGelFEZHajK0VSFAiHr23OicJSj6KPR3s=";
+    hash = "sha256-P0VKPqFolIStYrZtWKRH3jUZAeK51jeW1Z2v6ekQRbs=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-iGU1aAs7tPdsFYZ0juHbF4sAbqLVJeoK4Tg7usQz2zA=";
+  cargoHash = "sha256-Qwi68mC49O40cvtr9WV5F9+Re98d0Nhxpb3/VqNSFxo=";
 
   cargoBuildFlags = [
     "-p"
     "moonshine"
   ];
 
+  checkFlags = [
+    # disk usage is reported differently in the sandbox
+    "--skip=sandbox::profiles::tests::disk_usage_counts_files"
+  ];
+
   nativeBuildInputs = [
     cmake
     makeBinaryWrapper
@@ -155,6 +161,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # udev rules for input
     install -Dm644 dist/60-moonshine.rules "$out/lib/udev/rules.d/60-moonshine.rules"
+    install -Dm644 dist/72-moonshine-isolation.rules "$out/lib/udev/rules.d/72-moonshine-isolation.rules"
 
     # polkit rule for sleep inhibitor
     install -Dm644 dist/50-moonshine-inhibit-sleep.rules \
@@ -188,7 +195,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # xwayland is effectively mandatory; moonshine *can* technically
     # run without it, but many games won't work.
-    wrapProgram "$out/bin/moonshine" --prefix PATH : ${lib.makeBinPath [ xwayland ]}
+    wrapProgram "$out/bin/moonshine" --prefix PATH : ${
+      lib.makeBinPath [
+        bubblewrap
+        xwayland
+      ]
+    }
   '';
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
