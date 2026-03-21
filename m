From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] httptoolkit-server: 1.24.0 -> 1.24.2
Date: Sat, 21 Mar 2026 11:29:54 +0000
Message-ID: <501914.patch.73e355149a0d@nixpkgs.nixlore.dev>
In-Reply-To: <501914@nixpkgs.nixlore.dev>
References: <501914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501914/commits/73e355149a0d640e099581cbd5e68e0884263b3a
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a37dea1126c43fdc128027294853a8722e94c24)
---
 pkgs/by-name/ht/httptoolkit-server/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ht/httptoolkit-server/package.nix b/pkgs/by-name/ht/httptoolkit-server/package.nix
index bc5a3619d5da..b1960919d465 100644
--- a/pkgs/by-name/ht/httptoolkit-server/package.nix
+++ b/pkgs/by-name/ht/httptoolkit-server/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  nodejs_20,
+  nodejs_22,
   buildNpmPackage,
   fetchFromGitHub,
   writeShellScriptBin,
@@ -13,16 +13,18 @@
 }:
 
 let
-  nodejs = nodejs_20;
+  nodejs = nodejs_22;
   buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };
 
-  version = "1.24.0";
+  # update together with httptoolkit
+  # nixpkgs-update: no auto update
+  version = "1.24.2";
 
   src = fetchFromGitHub {
     owner = "httptoolkit";
     repo = "httptoolkit-server";
     tag = "v${version}";
-    hash = "sha256-bwtNJz72dgeojMETvobsFr9x1St5rCO/Mwu5DBmcMhs=";
+    hash = "sha256-tcUQe4YIUpQ9I5nq66K7LO84mLFo8YAdHY/c2HROSpk=";
   };
 
   overridesNodeModules = buildNpmPackage' {
@@ -30,7 +32,7 @@ let
     inherit version src;
     sourceRoot = "${src.name}/overrides/js";
 
-    npmDepsHash = "sha256-MtUJY9IxzkGPuoIXHAr9nNNF+NpEf2b/oAYauJPwdaw=";
+    npmDepsHash = "sha256-8cNGJdT8ndXa72ETttU2PjA8nfn+MTWesVVlA8GA1qQ=";
 
     dontBuild = true;
 
@@ -85,8 +87,6 @@ let
       # don't fetch node headers
       substituteInPlace node_modules/cmake-js/lib/dist.js \
           --replace-fail '!this.downloaded' 'false'
-
-      npm rebuild --verbose
     '';
 
     installPhase = ''
@@ -102,7 +102,7 @@ buildNpmPackage' {
 
   patches = [ ./only-build-for-one-platform.patch ];
 
-  npmDepsHash = "sha256-ZumcKqm0JFu8UR/6tnSDzv9ABULmhsUnHtNsYvmR0Ao=";
+  npmDepsHash = "sha256-vhTe7EccEX57h7LDtNaaLaNR8xHSOlbnLtGrs7qT7pY=";
 
   npmFlags = [ "--ignore-scripts" ];
 
