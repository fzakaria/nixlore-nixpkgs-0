From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.h1:_1.0.0_=E2=86=92_1.1.0?=
Date: Thu, 28 Aug 2025 06:06:52 +0000
Message-ID: <437795.patch.a03ce7ebd7f0@nixpkgs.nixlore.dev>
In-Reply-To: <437795@nixpkgs.nixlore.dev>
References: <437795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437795/commits/a03ce7ebd7f03ea82fb5bf611fe4c8f73d8f3c78
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/git/paf.nix    |  5 +++++
 pkgs/development/ocaml-modules/h1/default.nix | 10 ++++++----
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/git/paf.nix b/pkgs/development/ocaml-modules/git/paf.nix
index 55ab06726049..0867363720ca 100644
--- a/pkgs/development/ocaml-modules/git/paf.nix
+++ b/pkgs/development/ocaml-modules/git/paf.nix
@@ -23,6 +23,11 @@ buildDunePackage {
 
   inherit (git) version src;
 
+  postPatch = ''
+    substituteInPlace src/git-paf/dune --replace-fail bigstringaf 'bigstringaf bstr'
+    substituteInPlace src/git-paf/git_paf.ml --replace-fail Bigstringaf.t Bstr.t
+  '';
+
   minimalOCamlVersion = "4.08";
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/h1/default.nix b/pkgs/development/ocaml-modules/h1/default.nix
index 0f7fdebff65c..aad1f760a65b 100644
--- a/pkgs/development/ocaml-modules/h1/default.nix
+++ b/pkgs/development/ocaml-modules/h1/default.nix
@@ -3,11 +3,12 @@
   buildDunePackage,
   fetchurl,
   angstrom,
-  bigstringaf,
+  base64,
+  bstr,
   faraday,
   httpun-types,
   alcotest,
-  version ? "1.0.0",
+  version ? "1.1.0",
 }:
 
 buildDunePackage {
@@ -17,12 +18,13 @@ buildDunePackage {
 
   src = fetchurl {
     url = "https://github.com/robur-coop/ocaml-h1/releases/download/v${version}/h1-${version}.tbz";
-    hash = "sha256-uFHRcNmfHiFmdMAMKiS5KilIwMylf/AoJCfxllrIvRM=";
+    hash = "sha256-LTBn7TgBY5IBSfvpFJ1b2mMLT0XjwQvnk77qBqB8bTw=";
   };
 
   propagatedBuildInputs = [
     angstrom
-    bigstringaf
+    base64
+    bstr
     faraday
     httpun-types
   ];
