From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.wayland:_2.2_=E2=86=92_2.3?=
Date: Wed, 08 Jul 2026 13:42:56 +0000
Message-ID: <539617.patch.518f86ecf4b4@nixpkgs.nixlore.dev>
In-Reply-To: <539617@nixpkgs.nixlore.dev>
References: <539617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539617/commits/518f86ecf4b4a9275db35769b8d7df18fa615b3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wayland-proxy-virtwl: 0-unstable-2026-04-16 → 0-unstable-2026-07-08
---
 pkgs/by-name/wa/wayland-proxy-virtwl/package.nix   |  6 +++---
 pkgs/development/ocaml-modules/wayland/default.nix | 10 +++++-----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
index 55ae2edd6ec4..7cb3cebd4bba 100644
--- a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
+++ b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
@@ -9,13 +9,13 @@
 
 ocamlPackages.buildDunePackage {
   pname = "wayland-proxy-virtwl";
-  version = "0-unstable-2026-04-16";
+  version = "0-unstable-2026-07-08";
 
   src = fetchFromGitHub {
     owner = "talex5";
     repo = "wayland-proxy-virtwl";
-    rev = "60e759ca3e4e26444c4956fb85e24b7944d4d81a";
-    sha256 = "sha256-cqBXINcJJ8yrNzvMHio+6+eO0PFGUWR+sZSvBDxxOvs=";
+    rev = "fe4184da90d2fa337b63cecd64b98b386b32f55f";
+    hash = "sha256-zl1S9Zj/Mem4sG24NV2HqrwYx0Qnbqk35oisCgJkTSI=";
   };
 
   minimalOCamlVersion = "5.0";
diff --git a/pkgs/development/ocaml-modules/wayland/default.nix b/pkgs/development/ocaml-modules/wayland/default.nix
index 215b4811d655..4cf89ab2fca7 100644
--- a/pkgs/development/ocaml-modules/wayland/default.nix
+++ b/pkgs/development/ocaml-modules/wayland/default.nix
@@ -12,15 +12,15 @@
   eio_main,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "wayland";
-  version = "2.2";
+  version = "2.3";
 
   minimalOCamlVersion = "5.0";
 
   src = fetchurl {
-    url = "https://github.com/talex5/ocaml-wayland/releases/download/v${version}/wayland-${version}.tbz";
-    hash = "sha256-D4ggYKTP6UJO05dna44qqpMdhGEL6ynLLsnDVdGBliU=";
+    url = "https://github.com/talex5/ocaml-wayland/releases/download/v${finalAttrs.version}/wayland-${finalAttrs.version}.tbz";
+    hash = "sha256-EGJ6lPTO+XFHmRUo/NJG+PJ8y/MCbq/ezplbU+6UaKA=";
   };
 
   propagatedBuildInputs = [
@@ -48,4 +48,4 @@ buildDunePackage rec {
     maintainers = [ lib.maintainers.sternenseemann ];
     mainProgram = "wayland-scanner-ocaml";
   };
-}
+})
