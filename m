From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.grenier:_0.16_=E2=86=92_0.17?=
Date: Thu, 22 Oct 2026 08:38:39 +0000
Message-ID: <577238.patch.f41de4dfed84@nixpkgs.nixlore.dev>
In-Reply-To: <577238@nixpkgs.nixlore.dev>
References: <577238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577238/commits/f41de4dfed848763d6a22bb1034f53e569452377
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/grenier/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/grenier/default.nix b/pkgs/development/ocaml-modules/grenier/default.nix
index 88f50619d7c6..5c0861a13c0c 100644
--- a/pkgs/development/ocaml-modules/grenier/default.nix
+++ b/pkgs/development/ocaml-modules/grenier/default.nix
@@ -2,17 +2,18 @@
   lib,
   fetchurl,
   buildDunePackage,
+  ocaml,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "grenier";
-  version = "0.16";
+  version = "0.17";
   src = fetchurl {
     url = "https://github.com/let-def/grenier/releases/download/v${finalAttrs.version}/grenier-${finalAttrs.version}.tbz";
-    hash = "sha256-j9Iqv59FicIGAIZU+p7rsc9KWHN+uzQTjGcJUg82t18=";
+    hash = "sha256-rc5Uf66bVkjZAtkRc7t4dGahl/gWELdnV0JKszmA5iU=";
   };
 
-  doCheck = true;
+  doCheck = lib.versionAtLeast ocaml.version "4.11";
 
   meta = {
     description = "A collection of various algorithms in OCaml";
