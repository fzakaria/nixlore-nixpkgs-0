From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-store-veritysetup-generator: 1.0.1 -> 1.1.0
Date: Thu, 10 Sep 2026 19:15:41 +0000
Message-ID: <561977.patch.fdb29ef8d40f@nixpkgs.nixlore.dev>
In-Reply-To: <561977@nixpkgs.nixlore.dev>
References: <561977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561977/commits/fdb29ef8d40f136484d26d2b42a05801d6c3b25a
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/nix-store-veritysetup.nix        | 11 +++++++++++
 .../nix-store-veritysetup-generator/package.nix  | 16 ++++++++--------
 2 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/nix-store-veritysetup.nix b/nixos/modules/system/boot/nix-store-veritysetup.nix
index 6a4d9bd9cc20..5874acb10c9b 100644
--- a/nixos/modules/system/boot/nix-store-veritysetup.nix
+++ b/nixos/modules/system/boot/nix-store-veritysetup.nix
@@ -7,6 +7,8 @@
 
 let
   cfg = config.boot.initrd.nix-store-veritysetup;
+
+  json = pkgs.formats.json { };
 in
 {
   meta.maintainers = with lib.maintainers; [ nikstur ];
@@ -27,6 +29,15 @@ in
       contents = {
         "/etc/systemd/system-generators/nix-store-veritysetup-generator".source =
           "${lib.getExe pkgs.nix-store-veritysetup-generator}";
+
+        "/etc/systemd/generator-environment.json".source =
+          json.generate "systemd-generator-environment.json"
+            {
+              SYSTEMD_VERITYSETUP_PATH = "${config.boot.initrd.systemd.package}/lib/systemd/systemd-veritysetup";
+            };
+
+        "/etc/systemd/system-environment-generators/env-generator".source =
+          "${config.system.nixos-init.package}/bin/env-generator";
       };
 
       storePaths = [
diff --git a/pkgs/by-name/ni/nix-store-veritysetup-generator/package.nix b/pkgs/by-name/ni/nix-store-veritysetup-generator/package.nix
index 399b14c99382..fb7a5cab3686 100644
--- a/pkgs/by-name/ni/nix-store-veritysetup-generator/package.nix
+++ b/pkgs/by-name/ni/nix-store-veritysetup-generator/package.nix
@@ -8,23 +8,22 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nix-store-veritysetup-generator";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "nikstur";
     repo = "nix-store-veritysetup-generator";
-    rev = finalAttrs.version;
-    hash = "sha256-4VIPyhvPKRlEgX7roUMIyhSBqfrWPbbsdhyccxH8EIM=";
+    tag = finalAttrs.version;
+    hash = "sha256-xZNUqbI6a+RJfaJXBQYf5pAJNIiQdJ1PybeDR0TAfjk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/rust";
 
-  cargoHash = "sha256-nL9GiluLV12J/Kwkq2gAYmOWtPr6sG4ELoLj3UCgDtg=";
+  cargoHash = "sha256-ZTTHeScm4bSWfKHNgmfsxuBS6zTgn7OpFGiBYo0vcfY=";
 
-  env = {
-    SYSTEMD_VERITYSETUP_PATH = "${systemd}/lib/systemd/systemd-veritysetup";
-    SYSTEMD_ESCAPE_PATH = "${systemd}/bin/systemd-escape";
-  };
+  nativeCheckInputs = [
+    systemd
+  ];
 
   # Use a fake path in tests so that they are not dependent on specific Nix
   # Store paths and thus don't break on different Nixpkgs invocations. This is
@@ -42,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Systemd unit generator for a verity protected Nix Store";
     homepage = "https://github.com/nikstur/nix-store-veritysetup-generator";
+    changelog = "https://github.com/nikstur/nix-store-veritysetup-generator/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nikstur ];
     mainProgram = "nix-store-veritysetup-generator";
