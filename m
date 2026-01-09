From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 19:43:54 +0000
Message-ID: <478194.r3645281015@nixpkgs.nixlore.dev>
In-Reply-To: <478194@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#pullrequestreview-3645281015
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally, ended up with this patch set:

Patches
```patch
From a8e3f2e05fe823f92abe4e42b1580a1597bd58b6 Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Fri, 9 Jan 2026 19:10:16 +0000
Subject: [PATCH 1/4] Remove src binding

---
 pkgs/by-name/sm/smartmontools/package.nix | 42 ++++++++++-------------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index c9195b1feea5..5f0acc720c30 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -54,29 +54,25 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [ systemdLibs ];
   enableParallelBuilding = true;
 
-  drivedb =
-    let
-      src = fetchFromGitHub {
-        owner = "smartmontools";
-        repo = "smartmontools";
-        rev = "794fa5069ee298c82f93ff0a7f7ef6a5fdd10e5e";
-        hash = "sha256-WBed5elI+WsIiIJ1YVkdVGJ4XMrGRFIFWqk6ffVl0bU=";
-        # downloadToTemp doesn't work for fetchFromGitHub,
-        # so we move things out of $out, remove $out, move them back
-        postFetch = ''
-          mv "$out/smartmontools/drivedb.h" "$TMPDIR/drivedb.h"
-          rm -rf "$out"
-          mv "$TMPDIR/drivedb.h" "$out"
-        '';
-        passthru = {
-          # Necessary so that nix-update can update the drivedb
-          inherit src;
-          pname = "smartmontools-drivedb";
-          version = "${finalAttrs.version}-drivedb-unstable";
-        };
-      };
-    in
-    src;
+  drivedb = fetchFromGitHub {
+    owner = "smartmontools";
+    repo = "smartmontools";
+    rev = "794fa5069ee298c82f93ff0a7f7ef6a5fdd10e5e";
+    hash = "sha256-WBed5elI+WsIiIJ1YVkdVGJ4XMrGRFIFWqk6ffVl0bU=";
+    # downloadToTemp doesn't work for fetchFromGitHub,
+    # so we move things out of $out, remove $out, move them back
+    postFetch = ''
+      mv "$out/smartmontools/drivedb.h" "$TMPDIR/drivedb.h"
+      rm -rf "$out"
+      mv "$TMPDIR/drivedb.h" "$out"
+    '';
+    passthru = {
+      # Necessary so that nix-update can update the drivedb
+      src = finalAttrs.drivedb;
+      pname = "smartmontools-drivedb";
+      version = "${finalAttrs.version}-drivedb-unstable";
+    };
+  };
 
   passthru.updateScript = writeShellScript "update-smartmontools" ''
     # Update smartmontools
-- 
2.52.0
```
```patch
From 5cce98a38124f1e8173917eb82727a7941e9164d Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Fri, 9 Jan 2026 19:14:09 +0000
Subject: [PATCH 2/4] Fix update script

---
 pkgs/by-name/sm/smartmontools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index 5f0acc720c30..04a205611fcf 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -75,8 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   passthru.updateScript = writeShellScript "update-smartmontools" ''
+    # Set a default
+    UPDATE_NIX_ATTR_PATH="''${UPDATE_NIX_ATTR_PATH:-smartmontools}"
+
     # Update smartmontools
-    ${lib.getExe nix-update} --version-regex 'RELEASE_(\d+)_(\d+)(?:_(\d+))?'
+    ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH" --version-regex 'RELEASE_(\d+)_(\d+)(?:_(\d+))?'
 
     # Update drivedb.h
     branch="origin/$(nix-instantiate --eval --raw --attr "$UPDATE_NIX_ATTR_PATH.src.tag")_DRIVEDB"
-- 
2.52.0
```
```patch
From 3a986cf6a702d893e88d5936e2afe123d5fba45b Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Fri, 9 Jan 2026 19:17:22 +0000
Subject: [PATCH 3/4] Test: Revert to 7.2

---
 pkgs/by-name/sm/smartmontools/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index 04a205611fcf..74d9201a92b8 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartmontools";
-  version = "7.5";
+  version = "7.2";
 
   src = fetchFromGitHub {
     owner = "smartmontools";
     repo = "smartmontools";
     tag = "RELEASE_${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-/2J73F97yiPlUnGkzewWzU+sARaeqgVc/3ScjVlHhQE=";
+    hash = "sha256-FeeAYqy6vIpnfRxDbXhHylZYHVik8B8jbxP+gDfweuY=";
   };
 
   prePatch = ''
@@ -57,8 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
   drivedb = fetchFromGitHub {
     owner = "smartmontools";
     repo = "smartmontools";
-    rev = "794fa5069ee298c82f93ff0a7f7ef6a5fdd10e5e";
-    hash = "sha256-WBed5elI+WsIiIJ1YVkdVGJ4XMrGRFIFWqk6ffVl0bU=";
+    rev = "b1ed1008a8c2dc8a0c3db7be9ec5081199f2e5f9";
+    hash = "sha256-FeeAYqy6vIpnfRxDbXhHylZYHVik8B8jbxP+gDfweuY=";
     # downloadToTemp doesn't work for fetchFromGitHub,
     # so we move things out of $out, remove $out, move them back
     postFetch = ''
-- 
2.52.0
```
```patch
From 7761559337230be35abf00d319fb32c089e23951 Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Fri, 9 Jan 2026 19:18:51 +0000
Subject: [PATCH 4/4] Run update script

---
 pkgs/by-name/sm/smartmontools/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index 74d9201a92b8..7d936098b2b1 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartmontools";
-  version = "7.2";
+  version = "7.5";
 
   src = fetchFromGitHub {
     owner = "smartmontools";
     repo = "smartmontools";
     tag = "RELEASE_${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-FeeAYqy6vIpnfRxDbXhHylZYHVik8B8jbxP+gDfweuY=";
+    hash = "sha256-WBed5elI+WsIiIJ1YVkdVGJ4XMrGRFIFWqk6ffVl0bU=";
   };
 
   prePatch = ''
@@ -57,8 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
   drivedb = fetchFromGitHub {
     owner = "smartmontools";
     repo = "smartmontools";
-    rev = "b1ed1008a8c2dc8a0c3db7be9ec5081199f2e5f9";
-    hash = "sha256-FeeAYqy6vIpnfRxDbXhHylZYHVik8B8jbxP+gDfweuY=";
+    rev = "794fa5069ee298c82f93ff0a7f7ef6a5fdd10e5e";
+    hash = "sha256-WBed5elI+WsIiIJ1YVkdVGJ4XMrGRFIFWqk6ffVl0bU=";
     # downloadToTemp doesn't work for fetchFromGitHub,
     # so we move things out of $out, remove $out, move them back
     postFetch = ''
-- 
2.52.0
```
