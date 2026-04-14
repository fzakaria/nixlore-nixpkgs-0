From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coqPackages.jasmin:_2025.06.1_=E2=86=92_2026.03.1?=
Date: Tue, 14 Apr 2026 12:06:34 +0000
Message-ID: <509942.patch.82667aec892a@nixpkgs.nixlore.dev>
In-Reply-To: <509942@nixpkgs.nixlore.dev>
References: <509942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509942/commits/82667aec892a84f854a2a350d10a239bea1b18db
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/jasmin/default.nix            | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/coq-modules/jasmin/default.nix b/pkgs/development/coq-modules/jasmin/default.nix
index 12eca9fd9c44..ac01c30397b6 100644
--- a/pkgs/development/coq-modules/jasmin/default.nix
+++ b/pkgs/development/coq-modules/jasmin/default.nix
@@ -16,29 +16,24 @@
   inherit version;
   defaultVersion =
     let
-      case = coq: mc: out: {
-        cases = [
-          coq
-          mc
-        ];
-        inherit out;
-      };
+      case = case: out: { inherit case out; };
     in
     with lib.versions;
-    lib.switch
-      [ coq.coq-version mathcomp.version ]
-      [
-        (case (range "8.20" "9.1") (range "2.2" "2.4") "2025.06.1")
-        (case (range "8.19" "9.1") (range "2.2" "2.4") "2025.02.1")
-        (case (isEq "8.18") (isEq "2.2") "2024.07.2")
-      ]
-      null;
+    lib.switch coq.coq-version [
+      (case (range "8.20" "9.1") "2026.03.1")
+      (case (isEq "8.19") "2025.02.2")
+      (case (isEq "8.18") "2024.07.4")
+    ] null;
   releaseRev = v: "v${v}";
 
+  release."2026.03.1".hash = "sha256-CE+WbcG0lgKvaV/OSMlTp3fG+v82X41z/w7ynsM/LLg=";
+  release."2026.03.0".hash = "sha256-MzdVbZhXlb9JFLsf+23yJNFiGJDBJZGbX6Ox3/U1EzA=";
   release."2025.06.1".sha256 = "sha256-wEL1tN0HUa1Eb7FiQOBA6sAkuonrAMdkqq8gu9/CED0=";
   release."2025.06.0".sha256 = "sha256-XfTg7ofamzMWqmRIU1/MO+S/ieNjvNEhlgIqFrchdAQ=";
+  release."2025.02.2".hash = "sha256-ks0eWqKv7bqgHgMowqTFjKzuT9kMYl2Ozj2s1DaSdEo=";
   release."2025.02.1".sha256 = "sha256-8P2GdplB12Q0e0XdL77w3nQL1/6Xl/gQNhGTB0WX/8I=";
   release."2025.02.0".sha256 = "sha256-Jlf0+VPuYWXdWyKHKHSp7h/HuCCp4VkcrgDAmh7pi5s=";
+  release."2024.07.4".hash = "sha256-eA9xX8jhmt8HJAetBj1lrIOYn5edOjO8iHr8uvm9+lE=";
   release."2024.07.3".sha256 = "sha256-n/X8d7ILuZ07l24Ij8TxbQzAG7E8kldWFcUI65W4r+c=";
   release."2024.07.2".sha256 = "sha256-aF8SYY5jRxQ6iEr7t6mRN3BEmIDhJ53PGhuZiJGB+i8=";
 
