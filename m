From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] selinux (all): unify maintainers
Date: Sun, 01 Feb 2026 03:03:43 +0000
Message-ID: <485821.patch.f9a2e0161171@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821/commits/f9a2e0161171a0f20e99bf241350217073551c47
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libsepol is the primary package for changing SELinux maintainers.
Move everything there.
---
 pkgs/by-name/li/libsepol/package.nix          | 1 +
 pkgs/by-name/se/selinux-python/package.nix    | 5 +----
 pkgs/by-name/se/selinux-refpolicy/package.nix | 2 +-
 pkgs/by-name/se/selinux-sandbox/package.nix   | 2 +-
 pkgs/by-name/se/semodule-utils/package.nix    | 3 +--
 pkgs/by-name/se/setools/package.nix           | 2 +-
 6 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index ea4f28237f2f..9e06808644cf 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "SELinux binary policy manipulation library";
     homepage = "http://userspace.selinuxproject.org";
     platforms = lib.platforms.linux;
+    # Note: changing maintainers here changes maintainers for all SELinux-related libraries
     maintainers = with lib.maintainers; [
       RossComputerGuy
       numinit
diff --git a/pkgs/by-name/se/selinux-python/package.nix b/pkgs/by-name/se/selinux-python/package.nix
index 786796d3a2fc..168c10ad62a4 100644
--- a/pkgs/by-name/se/selinux-python/package.nix
+++ b/pkgs/by-name/se/selinux-python/package.nix
@@ -106,10 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "SELinux policy core utilities written in Python";
     license = lib.licenses.gpl2Plus;
     homepage = "https://selinuxproject.org";
-    maintainers = with lib.maintainers; [
-      RossComputerGuy
-      numinit
-    ];
+    inherit (libsepol.meta) maintainers;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/se/selinux-refpolicy/package.nix b/pkgs/by-name/se/selinux-refpolicy/package.nix
index 4eba28263afc..e57d9a84d808 100644
--- a/pkgs/by-name/se/selinux-refpolicy/package.nix
+++ b/pkgs/by-name/se/selinux-refpolicy/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "SELinux Reference Policy v2";
     homepage = "http://userspace.selinuxproject.org";
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    inherit (semodule-utils.meta) maintainers;
     license = lib.licenses.gpl2Only;
   };
 })
diff --git a/pkgs/by-name/se/selinux-sandbox/package.nix b/pkgs/by-name/se/selinux-sandbox/package.nix
index 962bb3f59f36..060fb77ad612 100644
--- a/pkgs/by-name/se/selinux-sandbox/package.nix
+++ b/pkgs/by-name/se/selinux-sandbox/package.nix
@@ -102,6 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     homepage = "https://selinuxproject.org";
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    inherit (selinux-python.meta) maintainers;
   };
 })
diff --git a/pkgs/by-name/se/semodule-utils/package.nix b/pkgs/by-name/se/semodule-utils/package.nix
index c4a98cd173d6..e8364954b4d1 100644
--- a/pkgs/by-name/se/semodule-utils/package.nix
+++ b/pkgs/by-name/se/semodule-utils/package.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "SELinux policy core utilities (packaging additions)";
     license = lib.licenses.gpl2Only;
-    inherit (libsepol.meta) homepage platforms;
-    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    inherit (libsepol.meta) homepage platforms maintainers;
   };
 })
diff --git a/pkgs/by-name/se/setools/package.nix b/pkgs/by-name/se/setools/package.nix
index 8fa713e48bca..2d73f3bc566f 100644
--- a/pkgs/by-name/se/setools/package.nix
+++ b/pkgs/by-name/se/setools/package.nix
@@ -65,7 +65,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       gpl2Only
       lgpl21Plus
     ];
-    maintainers = [ ];
+    inherit (libsepol.meta) maintainers;
     platforms = lib.platforms.linux;
   };
 })
