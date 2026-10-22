From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyzig: 2026_03_26 -> 2026_10_20
Date: Thu, 22 Oct 2026 12:07:13 +0000
Message-ID: <577341.patch.f1a99c414383@nixpkgs.nixlore.dev>
In-Reply-To: <577341@nixpkgs.nixlore.dev>
References: <577341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577341/commits/f1a99c4143832d10e7a7445e215a250984afe703
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/marler8997/anyzig/releases/tag/v2026_10_20
Diff: https://github.com/marler8997/anyzig/compare/v2026_03_26...v2026_10_20
---
 pkgs/by-name/an/anyzig/package.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
index 8be841607ffe..44c8ca521ff5 100644
--- a/pkgs/by-name/an/anyzig/package.nix
+++ b/pkgs/by-name/an/anyzig/package.nix
@@ -1,18 +1,18 @@
 {
   lib,
-  stdenvNoCC,
+  stdenv,
   fetchFromGitHub,
-  zig_0_14,
+  zig_0_17,
   nix-update-script,
 }:
 
 let
-  zig = zig_0_14;
+  zig = zig_0_17;
 in
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "anyzig";
-  version = "2026_03_26";
+  version = "2026_10_20";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,20 +21,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "marler8997";
     repo = "anyzig";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MQWFKVXsJdv/kV9Kn0GexiSLNDJdd9IGN9rQa2lhF6k=";
+    hash = "sha256-pQbMU7fR5bVT4Tgxq6kR0/uRgW0EpSkyWyZVTUXsHgM=";
   };
 
-  postPatch = ''
-    substituteInPlace build.zig.zon --replace-fail \
-      '12201a08d7eff7619c8eb8284691a3ff959861b4bdd87216f180ed136672fb4ea26f' \
-      'zipcmdline-0.0.0-AAAAAKBaAAAaCNfv92GcjrgoRpGj_5WYYbS92HIW8YDt'
-  '';
-
   nativeBuildInputs = [ zig ];
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-BeCa4IrFbb/bsz+ZuhKRUb9wV8a+JV/11FOBt8JJOKA=";
+    hash = "sha256-UHKvzdYb7akR87WucYdCa/hlfo+KQxV8BSug7BbIkHk=";
   };
 
   postConfigure = ''
