From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeroclaw: make npmDepsHash overrideable
Date: Sun, 29 Mar 2026 10:26:34 +0000
Message-ID: <504655.patch.7f4554ab5cf9@nixpkgs.nixlore.dev>
In-Reply-To: <504655@nixpkgs.nixlore.dev>
References: <504655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504655/commits/7f4554ab5cf91260976dc8b4dadd693868a67483
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroclaw/package.nix              | 7 ++++++-
 pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix | 5 ++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index d1375cbfa401..ef0674637202 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -10,6 +10,8 @@
   gitMinimal,
   versionCheckHook,
   nix-update-script,
+  # makes zeroclaw-web overrideable
+  npmDepsHash ? "sha256-RMiFoPj4cbUYONURsCp4FrNuy9bR1eRWqgAnACrVXsI=",
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,7 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch =
     let
-      zeroclaw-web = callPackage ./zeroclaw-web { inherit (finalAttrs) src version; };
+      zeroclaw-web = callPackage ./zeroclaw-web {
+        inherit (finalAttrs) src version;
+        inherit npmDepsHash;
+      };
     in
     ''
       mkdir -p web
diff --git a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
index 75315ffd8e35..607277a9e218 100644
--- a/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
+++ b/pkgs/by-name/ze/zeroclaw/zeroclaw-web/default.nix
@@ -2,16 +2,15 @@
   buildNpmPackage,
   src,
   version,
+  npmDepsHash,
   ...
 }:
 buildNpmPackage (finalAttrs: {
   pname = "zeroclaw-web";
-  inherit src version;
+  inherit src version npmDepsHash;
 
   sourceRoot = "${finalAttrs.src.name}/web";
 
-  npmDepsHash = "sha256-RMiFoPj4cbUYONURsCp4FrNuy9bR1eRWqgAnACrVXsI=";
-
   installPhase = ''
     runHook preInstall
 
