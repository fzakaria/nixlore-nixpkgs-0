From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/59] tellico: switch to Qt6
Date: Sat, 02 Aug 2025 07:02:14 +0000
Message-ID: <430298.patch.8d9a708f8918@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/8d9a708f89189a73f7c3f194df03badb76251a34
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tellico/default.nix | 3 ---
 pkgs/top-level/all-packages.nix            | 2 +-
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
index 3c16eccbde7c..04f77acb293b 100644
--- a/pkgs/applications/misc/tellico/default.nix
+++ b/pkgs/applications/misc/tellico/default.nix
@@ -2,14 +2,12 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  mkDerivation,
   cmake,
   exempi,
   extra-cmake-modules,
   karchive,
   kdoctools,
   kfilemetadata,
-  khtml,
   kitemmodels,
   knewstuff,
   kxmlgui,
@@ -49,7 +47,6 @@ stdenv.mkDerivation rec {
     exempi
     karchive
     kfilemetadata
-    khtml
     kitemmodels
     knewstuff
     kxmlgui
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c716092f7629..2ee3e6f0b9e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15689,7 +15689,7 @@ with pkgs;
     hasktags = haskellPackages.hasktags;
   };
 
-  tellico = libsForQt5.callPackage ../applications/misc/tellico { };
+  tellico = kdePackages.callPackage ../applications/misc/tellico { };
 
   termpdfpy = python3Packages.callPackage ../applications/misc/termpdf.py { };
 
