From: "Enrico Tassi" <Enrico.Tassi@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.rocq-elpi: 3.5.0 -> 3.7.0
Date: Mon, 23 Nov 2026 11:17:12 +0000
Message-ID: <592081.patch.4384d2ac8106@nixpkgs.nixlore.dev>
In-Reply-To: <592081@nixpkgs.nixlore.dev>
References: <592081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592081/commits/4384d2ac81069aebbe495de236353a097f744c80
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use elpi 4.1.1 by default, as required by rocq-elpi 3.7.0.
Rocq 9.0 stays on rocq-elpi 3.5.0 with elpi 3.8.0, since
hierarchy-builder 1.10.4 (needed with rocq-elpi 3.7.0) requires Rocq >= 9.1.
---
 pkgs/development/rocq-modules/rocq-elpi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/rocq-modules/rocq-elpi/default.nix b/pkgs/development/rocq-modules/rocq-elpi/default.nix
index f810722d335c..ca50c26c538c 100644
--- a/pkgs/development/rocq-modules/rocq-elpi/default.nix
+++ b/pkgs/development/rocq-modules/rocq-elpi/default.nix
@@ -17,6 +17,7 @@ let
       in
       with lib.versions;
       lib.switch rocq-core.rocq-version [
+        (case (range "9.1" "9.3") "4.1.1")
         (case (range "9.0" "9.3") "3.8.0")
         (case (range "9.0" "9.1") "3.4.5")
         (case (range "9.0" "9.1") "2.0.7")
@@ -37,12 +38,14 @@ let
       in
       with lib.versions;
       lib.switch rocq-core.rocq-version [
+        (case (range "9.1" "9.3") "3.7.0")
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
