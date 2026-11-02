From: "cottand" <nico.dc@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nomad_2_1: init at 2.1.1
Date: Mon, 02 Nov 2026 23:13:16 +0000
Message-ID: <582456.patch.0fb3b2d66adc@nixpkgs.nixlore.dev>
In-Reply-To: <582456@nixpkgs.nixlore.dev>
References: <582456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582456/commits/0fb3b2d66adc91bbe71c5553df9d9aeadf25b223
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-119168, CVE-2026-107347 and CVE-2026-102260.

Changelog: https://github.com/hashicorp/nomad/blob/v2.1.1/CHANGELOG.md
---
 .../networking/cluster/nomad/default.nix           | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix                    |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index 6076f4fedd42..9800a304b599 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildGo126Module,
+  buildGo127Module,
   fetchFromGitHub,
   nixosTests,
   installShellFiles,
@@ -81,6 +82,19 @@ rec {
 
   nomad = nomad_1_11;
 
+  nomad_2_1 = generic {
+    buildGoModule = buildGo127Module;
+    version = "2.1.1";
+    hash = "sha256-Cv6fe8AKNuTNAJYmNI6mgxP9NvVzGizZIYbUVVm8Olw=";
+    vendorHash = "sha256-d8PfBcwz/7Pi6nRhnKNpRkCDxqXMzw9graSa4AkB76A=";
+    license = lib.licenses.bsl11;
+    passthru.tests.nomad = nixosTests.nomad;
+    preCheck = ''
+      export PATH="$PATH:$NIX_BUILD_TOP/go/bin"
+    '';
+    __structuredAttrs = true;
+  };
+
   nomad_2_0 = generic {
     buildGoModule = buildGo126Module;
     version = "2.0.0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fd42e7f39a9..fc80a548b592 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2437,6 +2437,7 @@ with pkgs;
     nomad_1_10
     nomad_1_11
     nomad_2_0
+    nomad_2_1
     ;
 
   nth = with python3Packages; toPythonApplication name-that-hash;
