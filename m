From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] photoprism: 261007-65faaae5d -> 261029-963b58c50
Date: Fri, 30 Oct 2026 23:31:24 +0000
Message-ID: <581188.patch.0d3172207038@nixpkgs.nixlore.dev>
In-Reply-To: <581188@nixpkgs.nixlore.dev>
References: <581188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581188/commits/0d31722070386ef0686b9457aa9e030d73e3ad54
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoprism/backend.nix     | 6 +++---
 pkgs/by-name/ph/photoprism/frontend.nix    | 2 +-
 pkgs/by-name/ph/photoprism/onnxruntime.nix | 6 +++---
 pkgs/by-name/ph/photoprism/package.nix     | 4 ++--
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index eee392e27e5e..8a6ab27d994e 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   coreutils,
   python313,
   src,
@@ -25,7 +25,7 @@ let
     '';
   };
 in
-buildGoModule {
+buildGo127Module {
   inherit src version;
   pname = "photoprism-backend";
 
@@ -49,7 +49,7 @@ buildGoModule {
     substituteInPlace internal/commands/passwd.go --replace-fail '/bin/stty' "${coreutils}/bin/stty"
   '';
 
-  vendorHash = "sha256-CJXLK4AYslnlGhbqQkAz2di299xBpkB9L5GwJ0AbVxs=";
+  vendorHash = "sha256-w7QJKGyxVQZZ3xlz9yqS495oYIokR9qiUCgZu/VxXl0=";
 
   subPackages = [ "cmd/photoprism" ];
 
diff --git a/pkgs/by-name/ph/photoprism/frontend.nix b/pkgs/by-name/ph/photoprism/frontend.nix
index a3caf5a8e2dd..d1d2e1ab4df0 100644
--- a/pkgs/by-name/ph/photoprism/frontend.nix
+++ b/pkgs/by-name/ph/photoprism/frontend.nix
@@ -10,7 +10,7 @@ buildNpmPackage {
   inherit src version;
   pname = "photoprism-frontend";
 
-  npmDepsHash = "sha256-iU81WODu0RCoCZg8Ds/R5j0Dxa9YFzBtKCvnow+bcyE=";
+  npmDepsHash = "sha256-/n0AE1yj+T01lu7SDKJcVlExjlF28jHOlH1P0q8xoQA=";
 
   npmWorkspace = "frontend";
 
diff --git a/pkgs/by-name/ph/photoprism/onnxruntime.nix b/pkgs/by-name/ph/photoprism/onnxruntime.nix
index 07badbf673fc..3c4b9edd0f3a 100644
--- a/pkgs/by-name/ph/photoprism/onnxruntime.nix
+++ b/pkgs/by-name/ph/photoprism/onnxruntime.nix
@@ -10,13 +10,13 @@ let
   platform = if stdenv.hostPlatform.isAarch64 then "aarch64" else "x64";
   hash =
     if stdenv.hostPlatform.isAarch64 then
-      "sha256-5T/Az7cuUFAx4G4TxlHBy3hCTznxXTBPR6PVuQe8+fI="
+      "sha256-xbizzKMfPWQ6OzE7j0Li0PFqT879As2jQ9l71TBq+qs="
     else
-      "sha256-oo19ZayvwG+w9BbLQJmYdz9TFMfuv3fK+QeBKDHN/Gc=";
+      "sha256-zFxyuvWuXII4poQfCJcie+LQKCa5z5jq8C/e+u6wOlc=";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "photoprism-onnxruntime";
-  version = "1.29.1";
+  version = "1.31.0";
 
   # photoprism uses yalue/onnxruntime_go which expressly requires finding a version
   # of onnxruntime whose API version matches exactly what was found at build time.
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index 7a299dc1af43..fdd3c55036a6 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -19,14 +19,14 @@
 }:
 
 let
-  version = "261007-65faaae5d";
+  version = "261029-963b58c50";
   pname = "photoprism";
 
   src = fetchFromGitHub {
     owner = "photoprism";
     repo = "photoprism";
     tag = version;
-    hash = "sha256-cn+Xs4MYpvlOkrrSbYSoHuBgCfmdBDvKyRX1ovj4ppk=";
+    hash = "sha256-lbxqJWtFRmMZdGVSCx96aQB34ocsJd9Z4mDkaNRJVe4=";
   };
 
   backend = callPackage ./backend.nix { inherit src version; };
