From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tuios: make ghostty backend default and add pure-go variant
Date: Sun, 15 Nov 2026 14:47:46 +0000
Message-ID: <588617.patch.9f66addc30b5@nixpkgs.nixlore.dev>
In-Reply-To: <588617@nixpkgs.nixlore.dev>
References: <588617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588617/commits/9f66addc30b5f621eb0520ad03a872173f29e541
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuios-go/package.nix |  1 +
 pkgs/by-name/tu/tuios/package.nix    | 24 ++++++++++++++++++++----
 2 files changed, 21 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/tu/tuios-go/package.nix

diff --git a/pkgs/by-name/tu/tuios-go/package.nix b/pkgs/by-name/tu/tuios-go/package.nix
new file mode 100644
index 000000000000..4c76e4b6c0da
--- /dev/null
+++ b/pkgs/by-name/tu/tuios-go/package.nix
@@ -0,0 +1 @@
+{ tuios }: tuios.override { ghosttyBackend = false; }
diff --git a/pkgs/by-name/tu/tuios/package.nix b/pkgs/by-name/tu/tuios/package.nix
index 1b5524063dba..c6e1996f7340 100644
--- a/pkgs/by-name/tu/tuios/package.nix
+++ b/pkgs/by-name/tu/tuios/package.nix
@@ -1,15 +1,20 @@
 {
+  ghosttyBackend ? true,
+
   lib,
   stdenv,
+
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
+  libghostty-vt,
+  pkg-config,
   nix-update-script,
   versionCheckHook,
-  installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
-  pname = "tuios";
+  pname = "tuios" + lib.optionalString (!ghosttyBackend) "-go";
   version = "0.13.3";
 
   __structuredAttrs = true;
@@ -23,6 +28,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-6PboUWkjWLZjD0dxfLKmLjK0CV8S2cl2iMxt+3CybfU=";
 
+  tags = lib.optionals ghosttyBackend [ "ghostty" ];
+
   ldflags = [
     "-s"
     "-w"
@@ -32,7 +39,11 @@ buildGoModule (finalAttrs: {
     "-X=main.builtBy=nixpkgs"
   ];
 
-  env.GOWORK = "off";
+  env = {
+    GOWORK = "off";
+    CGO_ENABLED = if ghosttyBackend then "1" else "0";
+  };
+
   __darwinAllowLocalNetworking = true;
 
   subPackages = [
@@ -40,11 +51,16 @@ buildGoModule (finalAttrs: {
     "cmd/tuios-web"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ installShellFiles ] ++ lib.optionals ghosttyBackend [ pkg-config ];
+  buildInputs = lib.optionals ghosttyBackend [ libghostty-vt ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
   versionCheckProgramArg = "--version";
+  postVersionCheck = ''
+    "$out/bin/tuios" --version \
+      | grep --fixed-strings -- "[${if ghosttyBackend then "ghostty" else "pure-Go"} backend]"
+  '';
 
   checkFlags =
     let
