From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copyparty-{min,most,full-buggy}: tell nixpkgs-update not to run on these packages
Date: Thu, 04 Dec 2025 00:30:02 +0000
Message-ID: <467658.patch.fab23265d6c6@nixpkgs.nixlore.dev>
In-Reply-To: <467658@nixpkgs.nixlore.dev>
References: <467658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467658/commits/fab23265d6c6678e49a0526d6111ac8a9c26fdc9
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty-full-buggy/package.nix | 16 ++++++++++++++--
 pkgs/by-name/co/copyparty-min/package.nix        | 16 ++++++++++++++--
 pkgs/by-name/co/copyparty-most/package.nix       | 16 ++++++++++++++--
 3 files changed, 42 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/copyparty-full-buggy/package.nix b/pkgs/by-name/co/copyparty-full-buggy/package.nix
index d717d141a832..b8033827c5ef 100644
--- a/pkgs/by-name/co/copyparty-full-buggy/package.nix
+++ b/pkgs/by-name/co/copyparty-full-buggy/package.nix
@@ -1,5 +1,5 @@
 { copyparty }:
-copyparty.override {
+(copyparty.override {
   withHashedPasswords = true;
   withCertgen = true;
   withThumbnails = true;
@@ -14,4 +14,16 @@ copyparty.override {
   withSMB = true;
   nameSuffix = "-full-buggy";
   longDescription = "Full variant, all dependencies and features including those marked buggy";
-}
+}).overrideAttrs
+  (old: {
+    # don't try to update this package, just update `copyparty`
+    # nixpkgs-update: no auto update
+    passthru = old.passthru // {
+      updateScript = null;
+    };
+
+    meta = old.meta // {
+      # this serves two purposes: it changes the description, but also makes meta.position point to this file so that the 'no auto update' works
+      description = old.meta.description + " - full variant";
+    };
+  })
diff --git a/pkgs/by-name/co/copyparty-min/package.nix b/pkgs/by-name/co/copyparty-min/package.nix
index b2bd2b42ce53..bceaeaa63112 100644
--- a/pkgs/by-name/co/copyparty-min/package.nix
+++ b/pkgs/by-name/co/copyparty-min/package.nix
@@ -1,5 +1,5 @@
 { copyparty }:
-copyparty.override {
+(copyparty.override {
   withHashedPasswords = false;
   withCertgen = false;
   withThumbnails = false;
@@ -14,4 +14,16 @@ copyparty.override {
   withMagic = false;
   nameSuffix = "-min";
   longDescription = "Minimal variant, minimal dependencies and fewest features";
-}
+}).overrideAttrs
+  (old: {
+    # don't try to update this package, just update `copyparty`
+    # nixpkgs-update: no auto update
+    passthru = old.passthru // {
+      updateScript = null;
+    };
+
+    meta = old.meta // {
+      # this serves two purposes: it changes the description, but also makes meta.position point to this file so that the 'no auto update' works
+      description = old.meta.description + " - minimal variant";
+    };
+  })
diff --git a/pkgs/by-name/co/copyparty-most/package.nix b/pkgs/by-name/co/copyparty-most/package.nix
index 6e8fa8e8b205..038cb89b8c69 100644
--- a/pkgs/by-name/co/copyparty-most/package.nix
+++ b/pkgs/by-name/co/copyparty-most/package.nix
@@ -1,5 +1,5 @@
 { copyparty }:
-copyparty.override {
+(copyparty.override {
   withHashedPasswords = true;
   withCertgen = true;
   withThumbnails = true;
@@ -14,4 +14,16 @@ copyparty.override {
   withMagic = true;
   nameSuffix = "-most";
   longDescription = "Almost-full variant, all dependencies and features except those marked buggy";
-}
+}).overrideAttrs
+  (old: {
+    # don't try to update this package, just update `copyparty`
+    # nixpkgs-update: no auto update
+    passthru = old.passthru // {
+      updateScript = null;
+    };
+
+    meta = old.meta // {
+      # this serves two purposes: it changes the description, but also makes meta.position point to this file so that the 'no auto update' works
+      description = old.meta.description + " - most variant";
+    };
+  })
