From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openbao: 2.6.2 -> 2.7.0
Date: Sun, 13 Sep 2026 19:38:10 +0000
Message-ID: <562994.patch.9288848f50d0@nixpkgs.nixlore.dev>
In-Reply-To: <562994@nixpkgs.nixlore.dev>
References: <562994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562994/commits/9288848f50d0eecfeeaf5a23b95ee1730e6e3a52
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-1
---
 nixos/modules/services/security/openbao.nix |  2 +-
 pkgs/by-name/op/openbao/package.nix         | 22 ++++++++++-----------
 pkgs/by-name/op/openbao/ui.nix              |  4 ++--
 3 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
index edb4796ac127..a281773b796c 100644
--- a/nixos/modules/services/security/openbao.nix
+++ b/nixos/modules/services/security/openbao.nix
@@ -15,7 +15,7 @@ in
       enable = lib.mkEnableOption "OpenBao daemon";
 
       package = lib.mkPackageOption pkgs "openbao" {
-        example = "pkgs.openbao.override { withHsm = false; withUi = false; }";
+        example = "pkgs.openbao.override { withUi = false; }";
       };
 
       settings = lib.mkOption {
diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index f8f27f239081..340aded1d0a0 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -1,45 +1,43 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo127Module,
   installShellFiles,
   versionCheckHook,
   nix-update-script,
   nixosTests,
   callPackage,
-  stdenvNoCC,
   withUi ? true,
-  withHsm ? stdenvNoCC.hostPlatform.isLinux,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "openbao";
-  version = "2.6.2";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iFOah7LkuiL4MGhi6ANpgCYDYQl33gF+F4agdKLEFTk=";
+    hash = "sha256-FX/MQarIq4f4zdNoVlq8WJ+fsN2r1U/n4ISXloBc29g=";
   };
 
-  vendorHash = "sha256-gORWU9Yn+AX00mQD5uq9k7ksbkLVWv8W2N4IxEOsE88=";
+  vendorHash = "sha256-XAXzFzZcdAiAdW+rOJ8AmoPQLv/GOf5h11To11jVhg4=";
 
   proxyVendor = true;
 
   subPackages = [ "." ];
 
-  tags = lib.optional withHsm "hsm" ++ lib.optional withUi "ui";
+  tags = lib.optional withUi "ui";
 
   ldflags = [
     "-s"
-    "-X github.com/openbao/openbao/version.GitCommit=${finalAttrs.src.rev}"
-    "-X github.com/openbao/openbao/version.fullVersion=${finalAttrs.version}"
-    "-X github.com/openbao/openbao/version.buildDate=1970-01-01T00:00:00Z"
+    "-X github.com/openbao/openbao/v2/internal/version.GitCommit=${finalAttrs.src.rev}"
+    "-X github.com/openbao/openbao/v2/internal/version.fullVersion=${finalAttrs.version}"
+    "-X github.com/openbao/openbao/v2/internal/version.CommitDate=1970-01-01T00:00:00Z"
   ];
 
   postConfigure = lib.optionalString withUi ''
-    cp -r --no-preserve=mode ${finalAttrs.passthru.ui} http/web_ui
+    cp -r --no-preserve=mode ${finalAttrs.passthru.ui} internal/http/web_ui
   '';
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/openbao/ui.nix b/pkgs/by-name/op/openbao/ui.nix
index 44b2c4e1a377..b8b7cc76c095 100644
--- a/pkgs/by-name/op/openbao/ui.nix
+++ b/pkgs/by-name/op/openbao/ui.nix
@@ -33,12 +33,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-9Q5celZSwMgSS8qcj8sDH/JLv48lgDMOylANvXSnhsU=";
+    hash = "sha256-1xGtrzvB1mVh5kKxmANNcj9NJ7mIIEtKyvfunMuiiAM=";
   };
 
   postConfigure = ''
     substituteInPlace .ember-cli \
-      --replace-fail "../http/web_ui" "$out"
+      --replace-fail "../internal/http/web_ui" "$out"
   '';
 
   dontInstall = true;
