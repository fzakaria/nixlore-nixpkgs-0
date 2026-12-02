From: "Matias Zwinger" <matias@zwinger.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cross-seed: 6.13.7 -> 6.13.9
Date: Wed, 02 Dec 2026 11:27:24 +0000
Message-ID: <596562.patch.7069266bc819@nixpkgs.nixlore.dev>
In-Reply-To: <596562@nixpkgs.nixlore.dev>
References: <596562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596562/commits/7069266bc819080c56259fce45d20960b128db9f
X-GitHub-Login: mk3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit also switches nodejs 22 for the nixpkgs default nodejs
version (https://github.com/NixOS/nixpkgs/issues/581880). The bug which
required using 22 in the first place has been fixed:
https://github.com/cross-seed/cross-seed/issues/1174.
---
 pkgs/by-name/cr/cross-seed/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cr/cross-seed/package.nix b/pkgs/by-name/cr/cross-seed/package.nix
index eedd36cb3765..587cbc88633f 100644
--- a/pkgs/by-name/cr/cross-seed/package.nix
+++ b/pkgs/by-name/cr/cross-seed/package.nix
@@ -4,22 +4,21 @@
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
-  nodejs_22,
 }:
 
 # Override can be removed once cross-seed v7 releases
-buildNpmPackage.override { nodejs = nodejs_22; } rec {
+buildNpmPackage rec {
   pname = "cross-seed";
-  version = "6.13.7";
+  version = "6.13.9";
 
   src = fetchFromGitHub {
     owner = "cross-seed";
     repo = "cross-seed";
     tag = "v${version}";
-    hash = "sha256-+7A4UGIY75hvF0JvtIr6nGNdXkUE0XV9TFpEQz9OW+Y=";
+    hash = "sha256-8WdSolN/AbW7C7HKrQpA3S+yndYJSq6eQ0/ahqHvHpc=";
   };
 
-  npmDepsHash = "sha256-HoIiO7cj4JNY+sJEuH1v0AgagDuBTySJaoVo/4SsfIc=";
+  npmDepsHash = "sha256-60YMls10w+PxgNLq2Bl3DXBUt3EWtQL5Zotn/ft+U5E=";
 
   passthru = {
     updateScript = nix-update-script { };
