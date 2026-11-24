From: "Enrico Tassi" <Enrico.Tassi@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.rocq-elpi: 3.5.0 -> 3.7.0
Date: Tue, 24 Nov 2026 08:45:36 +0000
Message-ID: <592485.patch.e5f7c45737e5@nixpkgs.nixlore.dev>
In-Reply-To: <592485@nixpkgs.nixlore.dev>
References: <592485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592485/commits/e5f7c45737e56ddb60d32a68773353cff8a1a679
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use elpi 4.1.1 by default, as required by rocq-elpi 3.7.0.
---
 pkgs/development/rocq-modules/rocq-elpi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/rocq-modules/rocq-elpi/default.nix b/pkgs/development/rocq-modules/rocq-elpi/default.nix
index f810722d335c..1e5e06a0edef 100644
--- a/pkgs/development/rocq-modules/rocq-elpi/default.nix
+++ b/pkgs/development/rocq-modules/rocq-elpi/default.nix
@@ -17,6 +17,7 @@ let
       in
       with lib.versions;
       lib.switch rocq-core.rocq-version [
+        (case (range "9.0" "9.3") "4.1.1")
         (case (range "9.0" "9.3") "3.8.0")
         (case (range "9.0" "9.1") "3.4.5")
         (case (range "9.0" "9.1") "2.0.7")
@@ -37,12 +38,14 @@ let
       in
       with lib.versions;
       lib.switch rocq-core.rocq-version [
+        (case (range "9.0" "9.3") "3.7.0")
         (case (range "9.0" "9.3") "3.5.0")
         (case (range "9.0" "9.2") "3.4.0")
         (case (range "9.0" "9.1") "3.2.0")
         (case (range "9.0" "9.1") "2.6.0")
         (case "9.0" "2.5.2")
       ] null;
+    release."3.7.0".sha256 = "sha256-SR1mZZUFIBQxgDaRBivkduXR2gq1FYEg19SVyMnoq2o=";
     release."3.5.0".sha256 = "sha256-k6kbkFRngQmKUP0owiFOxJzdJVRte5IlZWG4Tpqd3YU=";
     release."3.4.0".sha256 = "sha256-8x2Sa/+pUpXEqB+NdyfOyw6Yyzp6Q1k5LnhrjG/qJNM=";
     release."3.3.0".sha256 = "sha256-wcsUpw7S+H9CaXuz+W3g22IFWO2cLllJ4xm2qLTG0nM=";
