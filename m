From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.mparser: small cleaning
Date: Tue, 25 Nov 2025 15:02:58 +0000
Message-ID: <464953.patch.d66d93392df9@nixpkgs.nixlore.dev>
In-Reply-To: <464953@nixpkgs.nixlore.dev>
References: <464953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464953/commits/d66d93392df96f7b8b751b65ba605a0cc61d5ce6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f7a8a63fa880b790078301a929b57ebbb62541e)
---
 pkgs/development/ocaml-modules/mparser/default.nix | 9 ++++-----
 pkgs/development/ocaml-modules/mparser/pcre.nix    | 1 -
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mparser/default.nix b/pkgs/development/ocaml-modules/mparser/default.nix
index d9fa6326e93f..78f852371e9b 100644
--- a/pkgs/development/ocaml-modules/mparser/default.nix
+++ b/pkgs/development/ocaml-modules/mparser/default.nix
@@ -4,16 +4,15 @@
   buildDunePackage,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "mparser";
   version = "1.3";
-  useDune2 = true;
 
   src = fetchFromGitHub {
     owner = "murmour";
     repo = "mparser";
-    rev = version;
-    sha256 = "16j19v16r42gcsii6a337zrs5cxnf12ig0vaysxyr7sq5lplqhkx";
+    tag = finalAttrs.version;
+    hash = "sha256-fUJMLy1Yn+y79mqDF0VwtrOi8z9jKBOjZk+QbMJOQZo=";
   };
 
   meta = {
@@ -22,4 +21,4 @@ buildDunePackage rec {
     homepage = "https://github.com/murmour/mparser";
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/mparser/pcre.nix b/pkgs/development/ocaml-modules/mparser/pcre.nix
index c2f81d1c149a..5b9c15797dc1 100644
--- a/pkgs/development/ocaml-modules/mparser/pcre.nix
+++ b/pkgs/development/ocaml-modules/mparser/pcre.nix
@@ -6,7 +6,6 @@
 
 buildDunePackage {
   pname = "mparser-pcre";
-  useDune2 = true;
 
   inherit (mparser) src version;
 
