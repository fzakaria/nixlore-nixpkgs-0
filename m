From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dcpomatic: add updateScript
Date: Thu, 26 Nov 2026 16:37:55 +0000
Message-ID: <593710.patch.3a1f2e9ca28a@nixpkgs.nixlore.dev>
In-Reply-To: <593710@nixpkgs.nixlore.dev>
References: <593710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593710/commits/3a1f2e9ca28a62b1d164815763228ef995f13d95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2c56ddf1bb4cab87b1207aa77325fe1b144d2c4)
---
 pkgs/by-name/dc/dcpomatic/asdcplib.nix | 10 ++++++++
 pkgs/by-name/dc/dcpomatic/leqm-nrt.nix | 14 +++++++++++
 pkgs/by-name/dc/dcpomatic/libcxml.nix  | 10 ++++++++
 pkgs/by-name/dc/dcpomatic/libdcp.nix   | 10 ++++++++
 pkgs/by-name/dc/dcpomatic/libsub.nix   | 10 ++++++++
 pkgs/by-name/dc/dcpomatic/libttf.nix   | 10 ++++++++
 pkgs/by-name/dc/dcpomatic/package.nix  | 33 ++++++++++++++++++++++++++
 7 files changed, 97 insertions(+)

diff --git a/pkgs/by-name/dc/dcpomatic/asdcplib.nix b/pkgs/by-name/dc/dcpomatic/asdcplib.nix
index e6633fc44696..323cc69a6ed3 100644
--- a/pkgs/by-name/dc/dcpomatic/asdcplib.nix
+++ b/pkgs/by-name/dc/dcpomatic/asdcplib.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  gitUpdater,
 
   wafHook,
   python3,
@@ -41,6 +42,15 @@ stdenv.mkDerivation (finalAttrs: {
     boost
   ];
 
+  passthru.updateScript =
+    gitUpdater {
+      rev-prefix = "v";
+      attrPath = "dcpomatic.asdcplib";
+    }
+    // {
+      supportedFeatures = [ ];
+    };
+
   __structuredAttrs = true;
   strictDeps = true;
 
diff --git a/pkgs/by-name/dc/dcpomatic/leqm-nrt.nix b/pkgs/by-name/dc/dcpomatic/leqm-nrt.nix
index b0f281edbe90..6c96551bbd3f 100644
--- a/pkgs/by-name/dc/dcpomatic/leqm-nrt.nix
+++ b/pkgs/by-name/dc/dcpomatic/leqm-nrt.nix
@@ -2,11 +2,14 @@
   stdenv,
   lib,
   fetchgit,
+  unstableGitUpdater,
+
   wafHook,
   python3,
   gitMinimal,
   pkg-config,
   libsndfile,
+  coreutils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,6 +33,17 @@ stdenv.mkDerivation (finalAttrs: {
     libsndfile
   ];
 
+  passthru.updateScript = [
+    "${coreutils}/bin/env"
+    "UPDATE_NIX_ATTR_PATH=dcpomatic.leqm-nrt"
+    "UPDATE_NIX_PNAME=leqm-nrt"
+    "UPDATE_NIX_OLD_VERSION=${finalAttrs.version}"
+  ]
+  ++ unstableGitUpdater {
+    tagPrefix = "v";
+    branch = "carl";
+  };
+
   __structuredAttrs = true;
   strictDeps = true;
 
diff --git a/pkgs/by-name/dc/dcpomatic/libcxml.nix b/pkgs/by-name/dc/dcpomatic/libcxml.nix
index f0c5430dfe35..bb09fa308807 100644
--- a/pkgs/by-name/dc/dcpomatic/libcxml.nix
+++ b/pkgs/by-name/dc/dcpomatic/libcxml.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  gitUpdater,
 
   wafHook,
   python3,
@@ -41,6 +42,15 @@ stdenv.mkDerivation (finalAttrs: {
     boost
   ];
 
+  passthru.updateScript =
+    gitUpdater {
+      rev-prefix = "v";
+      attrPath = "dcpomatic.libcxml";
+    }
+    // {
+      supportedFeatures = [ ];
+    };
+
   __structuredAttrs = true;
   strictDeps = true;
 
diff --git a/pkgs/by-name/dc/dcpomatic/libdcp.nix b/pkgs/by-name/dc/dcpomatic/libdcp.nix
index 3b006dd2993a..a454eadb8c25 100644
--- a/pkgs/by-name/dc/dcpomatic/libdcp.nix
+++ b/pkgs/by-name/dc/dcpomatic/libdcp.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  gitUpdater,
 
   wafHook,
   python3,
@@ -71,6 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
     asdcplib
   ];
 
+  passthru.updateScript =
+    gitUpdater {
+      rev-prefix = "v";
+      attrPath = "dcpomatic.libdcp";
+    }
+    // {
+      supportedFeatures = [ ];
+    };
+
   __structuredAttrs = true;
 
   meta = {
diff --git a/pkgs/by-name/dc/dcpomatic/libsub.nix b/pkgs/by-name/dc/dcpomatic/libsub.nix
index a8b9243a9f26..ca3096b533f5 100644
--- a/pkgs/by-name/dc/dcpomatic/libsub.nix
+++ b/pkgs/by-name/dc/dcpomatic/libsub.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  gitUpdater,
 
   wafHook,
   python3,
@@ -43,6 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
   ];
 
+  passthru.updateScript =
+    gitUpdater {
+      rev-prefix = "v";
+      attrPath = "dcpomatic.libsub";
+    }
+    // {
+      supportedFeatures = [ ];
+    };
+
   __structuredAttrs = true;
   strictDeps = true;
 
diff --git a/pkgs/by-name/dc/dcpomatic/libttf.nix b/pkgs/by-name/dc/dcpomatic/libttf.nix
index 0447c3aa57b0..ac137e403d58 100644
--- a/pkgs/by-name/dc/dcpomatic/libttf.nix
+++ b/pkgs/by-name/dc/dcpomatic/libttf.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  gitUpdater,
 
   wafHook,
   python3,
@@ -33,6 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
   ];
 
+  passthru.updateScript =
+    gitUpdater {
+      rev-prefix = "v";
+      attrPath = "dcpomatic.libttf";
+    }
+    // {
+      supportedFeatures = [ ];
+    };
+
   __structuredAttrs = true;
   strictDeps = true;
 
diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
index cc7e615b8b1d..0827b96ec6ee 100644
--- a/pkgs/by-name/dc/dcpomatic/package.nix
+++ b/pkgs/by-name/dc/dcpomatic/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchgit,
   callPackage,
+  gitUpdater,
+  _experimental-update-script-combinators,
 
   wafHook,
   wrapGAppsHook3,
@@ -104,6 +106,37 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${libdcp}/share/libdcp $out/share/libdcp
   '';
 
+  passthru = {
+    inherit
+      libcxml
+      asdcplib
+      leqm-nrt
+      libttf
+      libsub
+      libdcp
+      ;
+
+    updateScript = _experimental-update-script-combinators.sequence [
+      (
+        (gitUpdater {
+          attrPath = "dcpomatic";
+          rev-prefix = "v";
+          # 2.19.x is a pre-release
+          ignoredVersions = "^2\\.19\\.";
+        })
+        // {
+          supportedFeatures = [ ];
+        }
+      )
+      libcxml.updateScript
+      asdcplib.updateScript
+      leqm-nrt.updateScript
+      libttf.updateScript
+      libsub.updateScript
+      libdcp.updateScript
+    ];
+  };
+
   __structuredAttrs = true;
   strictDeps = true;
 
