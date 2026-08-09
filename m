From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] kdePackages.{baloo,frameworkintegration,kglobalaccel,kidletime,krunner,modemmanager-qt,networkmanager-qt,bluez-qt,kded,kdesu}: exclude from darwin
Date: Sun, 09 Aug 2026 16:05:07 +0000
Message-ID: <550837.patch.b9ee907b5df7@nixpkgs.nixlore.dev>
In-Reply-To: <550837@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837/commits/b9ee907b5df75c3775356f015f99f612e4cd505b
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/baloo/default.nix                |  3 +++
 pkgs/kde/frameworks/bluez-qt/default.nix             |  3 +++
 pkgs/kde/frameworks/frameworkintegration/default.nix |  3 +++
 pkgs/kde/frameworks/kded/default.nix                 | 11 +++++++++--
 pkgs/kde/frameworks/kdesu/default.nix                |  7 ++++++-
 pkgs/kde/frameworks/kglobalaccel/default.nix         |  3 +++
 pkgs/kde/frameworks/kidletime/default.nix            |  3 +++
 pkgs/kde/frameworks/krunner/default.nix              |  3 +++
 pkgs/kde/frameworks/modemmanager-qt/default.nix      |  3 +++
 pkgs/kde/frameworks/networkmanager-qt/default.nix    |  3 +++
 10 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/frameworks/baloo/default.nix b/pkgs/kde/frameworks/baloo/default.nix
index dc05d254dfd5..da5a8222f23d 100644
--- a/pkgs/kde/frameworks/baloo/default.nix
+++ b/pkgs/kde/frameworks/baloo/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  lib,
   qtdeclarative,
   lmdb,
 }:
@@ -15,4 +16,6 @@ mkKdeDerivation {
     qtdeclarative
     lmdb
   ];
+
+  meta.badPlatforms = lib.platforms.darwin;
 }
diff --git a/pkgs/kde/frameworks/bluez-qt/default.nix b/pkgs/kde/frameworks/bluez-qt/default.nix
index 24814d0d8d38..dffe2e81f1ab 100644
--- a/pkgs/kde/frameworks/bluez-qt/default.nix
+++ b/pkgs/kde/frameworks/bluez-qt/default.nix
@@ -1,9 +1,12 @@
 {
   mkKdeDerivation,
+  lib,
   qtdeclarative,
 }:
 mkKdeDerivation {
   pname = "bluez-qt";
 
   extraBuildInputs = [ qtdeclarative ];
+
+  meta.badPlatforms = lib.platforms.darwin;
 }
diff --git a/pkgs/kde/frameworks/frameworkintegration/default.nix b/pkgs/kde/frameworks/frameworkintegration/default.nix
index 938ed4e1c081..d9d0f2633ea4 100644
--- a/pkgs/kde/frameworks/frameworkintegration/default.nix
+++ b/pkgs/kde/frameworks/frameworkintegration/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  lib,
   pkg-config,
   packagekit-qt,
 }:
@@ -8,4 +9,6 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [ packagekit-qt ];
+
+  meta.badPlatforms = lib.platforms.darwin;
 }
diff --git a/pkgs/kde/frameworks/kded/default.nix b/pkgs/kde/frameworks/kded/default.nix
index 2eecc23ab836..66f9abf76423 100644
--- a/pkgs/kde/frameworks/kded/default.nix
+++ b/pkgs/kde/frameworks/kded/default.nix
@@ -1,5 +1,12 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  lib,
+}:
 mkKdeDerivation {
   pname = "kded";
-  meta.mainProgram = "kded6";
+
+  meta = {
+    mainProgram = "kded6";
+    badPlatforms = lib.platforms.darwin;
+  };
 }
diff --git a/pkgs/kde/frameworks/kdesu/default.nix b/pkgs/kde/frameworks/kdesu/default.nix
index 479c7cc6a4af..c9680e10eae5 100644
--- a/pkgs/kde/frameworks/kdesu/default.nix
+++ b/pkgs/kde/frameworks/kdesu/default.nix
@@ -1,7 +1,12 @@
-{ mkKdeDerivation }:
+{
+  mkKdeDerivation,
+  lib,
+}:
 mkKdeDerivation {
   pname = "kdesu";
 
   # Look for NixOS SUID wrapper first
   patches = [ ./kdesu-search-for-wrapped-daemon-first.patch ];
+
+  meta.badPlatforms = lib.platforms.darwin;
 }
diff --git a/pkgs/kde/frameworks/kglobalaccel/default.nix b/pkgs/kde/frameworks/kglobalaccel/default.nix
index 10d40753ae30..59f2dd053b1d 100644
--- a/pkgs/kde/frameworks/kglobalaccel/default.nix
+++ b/pkgs/kde/frameworks/kglobalaccel/default.nix
@@ -1,9 +1,12 @@
 {
   mkKdeDerivation,
+  lib,
   qttools,
 }:
 mkKdeDerivation {
   pname = "kglobalaccel";
 
   extraNativeBuildInputs = [ qttools ];
+
+  meta.badPlatforms = lib.platforms.darwin;
 }
diff --git a/pkgs/kde/frameworks/kidletime/default.nix b/pkgs/kde/frameworks/kidletime/default.nix
index ccd0b7314aaf..e2f121e85d32 100644
--- a/pkgs/kde/frameworks/kidletime/default.nix
+++ b/pkgs/kde/frameworks/kidletime/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  lib,
   qtwayland,
   pkg-config,
   libxscrnsaver,
@@ -12,4 +13,6 @@ mkKdeDerivation {
     qtwayland
     libxscrnsaver
   ];
+
+  meta.badPlatforms = lib.platforms.darwin;
 }
diff --git a/pkgs/kde/frameworks/krunner/default.nix b/pkgs/kde/frameworks/krunner/default.nix
index fcdc91e68e85..f10dbb058908 100644
--- a/pkgs/kde/frameworks/krunner/default.nix
+++ b/pkgs/kde/frameworks/krunner/default.nix
@@ -1,9 +1,12 @@
 {
   mkKdeDerivation,
+  lib,
   plasma-activities,
 }:
 mkKdeDerivation {
   pname = "krunner";
 
   extraBuildInputs = [ plasma-activities ];
+
+  meta.badPlatforms = lib.platforms.darwin;
 }
diff --git a/pkgs/kde/frameworks/modemmanager-qt/default.nix b/pkgs/kde/frameworks/modemmanager-qt/default.nix
index 5acc420a8909..7ef70b8c12cf 100644
--- a/pkgs/kde/frameworks/modemmanager-qt/default.nix
+++ b/pkgs/kde/frameworks/modemmanager-qt/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  lib,
   pkg-config,
   modemmanager,
 }:
@@ -8,4 +9,6 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [ pkg-config ];
   extraPropagatedBuildInputs = [ modemmanager ];
+
+  meta.badPlatforms = lib.platforms.darwin;
 }
diff --git a/pkgs/kde/frameworks/networkmanager-qt/default.nix b/pkgs/kde/frameworks/networkmanager-qt/default.nix
index e276cb3a82ba..3a5d9cb97e76 100644
--- a/pkgs/kde/frameworks/networkmanager-qt/default.nix
+++ b/pkgs/kde/frameworks/networkmanager-qt/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  lib,
   qtdeclarative,
   pkg-config,
   networkmanager,
@@ -10,4 +11,6 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [ qtdeclarative ];
   extraPropagatedBuildInputs = [ networkmanager ];
+
+  meta.badPlatforms = lib.platforms.darwin;
 }
