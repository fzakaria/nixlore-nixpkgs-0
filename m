From: "Anna Oake" <anna@oa.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: do not update child packages
Date: Mon, 02 Mar 2026 12:52:08 +0000
Message-ID: <495822.patch.73e3e72c0fdc@nixpkgs.nixlore.dev>
In-Reply-To: <495822@nixpkgs.nixlore.dev>
References: <495822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495822/commits/73e3e72c0fdc6ed42aa6ba86df4e0117e692fb81
X-GitHub-Login: anna-oake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird-management/package.nix | 2 ++
 pkgs/by-name/ne/netbird-relay/package.nix      | 2 ++
 pkgs/by-name/ne/netbird-signal/package.nix     | 2 ++
 pkgs/by-name/ne/netbird-ui/package.nix         | 2 ++
 pkgs/by-name/ne/netbird-upload/package.nix     | 2 ++
 pkgs/by-name/ne/netbird/package.nix            | 3 ---
 6 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbird-management/package.nix b/pkgs/by-name/ne/netbird-management/package.nix
index e56743ab82fe..1131d4bc8203 100644
--- a/pkgs/by-name/ne/netbird-management/package.nix
+++ b/pkgs/by-name/ne/netbird-management/package.nix
@@ -1,3 +1,5 @@
+# nixpkgs-update: no auto update
+# updated via the parent 'netbird' derivation
 { netbird }:
 
 netbird.override {
diff --git a/pkgs/by-name/ne/netbird-relay/package.nix b/pkgs/by-name/ne/netbird-relay/package.nix
index 7eb4459c9dd1..7d46542836b6 100644
--- a/pkgs/by-name/ne/netbird-relay/package.nix
+++ b/pkgs/by-name/ne/netbird-relay/package.nix
@@ -1,3 +1,5 @@
+# nixpkgs-update: no auto update
+# updated via the parent 'netbird' derivation
 { netbird }:
 
 netbird.override {
diff --git a/pkgs/by-name/ne/netbird-signal/package.nix b/pkgs/by-name/ne/netbird-signal/package.nix
index 6e994d7cbd72..1ac7e8717391 100644
--- a/pkgs/by-name/ne/netbird-signal/package.nix
+++ b/pkgs/by-name/ne/netbird-signal/package.nix
@@ -1,3 +1,5 @@
+# nixpkgs-update: no auto update
+# updated via the parent 'netbird' derivation
 { netbird }:
 
 netbird.override {
diff --git a/pkgs/by-name/ne/netbird-ui/package.nix b/pkgs/by-name/ne/netbird-ui/package.nix
index 297e40c870d0..069acc026684 100644
--- a/pkgs/by-name/ne/netbird-ui/package.nix
+++ b/pkgs/by-name/ne/netbird-ui/package.nix
@@ -1,3 +1,5 @@
+# nixpkgs-update: no auto update
+# updated via the parent 'netbird' derivation
 { netbird }:
 
 netbird.override {
diff --git a/pkgs/by-name/ne/netbird-upload/package.nix b/pkgs/by-name/ne/netbird-upload/package.nix
index 5ca47f5a59f6..2a777b78af7b 100644
--- a/pkgs/by-name/ne/netbird-upload/package.nix
+++ b/pkgs/by-name/ne/netbird-upload/package.nix
@@ -1,3 +1,5 @@
+# nixpkgs-update: no auto update
+# updated via the parent 'netbird' derivation
 { netbird }:
 
 netbird.override {
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 3b38bcc0481a..d5225dba1fce 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -19,7 +19,6 @@
   netbird-ui,
   netbird-upload,
   componentName ? "client",
-  needsUpdateScript ? componentName == "client",
 }:
 let
   /*
@@ -152,8 +151,6 @@ buildGoModule (finalAttrs: {
         netbird-upload
         ;
     };
-  }
-  // lib.attrsets.optionalAttrs needsUpdateScript {
     updateScript = nix-update-script { };
   };
 
