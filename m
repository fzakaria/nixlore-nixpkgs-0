From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libimobiledevice: 1.3.0-unstable-2024-05-20 -> 1.4.0
Date: Thu, 21 Aug 2025 13:29:27 +0000
Message-ID: <435575.patch.ccce54e575b9@nixpkgs.nixlore.dev>
In-Reply-To: <435575@nixpkgs.nixlore.dev>
References: <435575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435575/commits/ccce54e575b9510c201899797b94f8425873f5a4
X-GitHub-Login: nxm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libimobiledevice/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/li/libimobiledevice/package.nix b/pkgs/by-name/li/libimobiledevice/package.nix
index 9a630dedf1fb..5c1909b5eb95 100644
--- a/pkgs/by-name/li/libimobiledevice/package.nix
+++ b/pkgs/by-name/li/libimobiledevice/package.nix
@@ -9,6 +9,7 @@
   libgcrypt,
   libplist,
   libtasn1,
+  libtatsu,
   libusbmuxd,
   libimobiledevice-glue,
   unstableGitUpdater,
@@ -16,25 +17,15 @@
 
 stdenv.mkDerivation rec {
   pname = "libimobiledevice";
-  version = "1.3.0-unstable-2024-05-20";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libimobiledevice";
-    rev = "9ccc52222c287b35e41625cc282fb882544676c6";
-    hash = "sha256-pNvtDGUlifp10V59Kah4q87TvLrcptrCJURHo+Y+hs4=";
+    tag = version;
+    hash = "sha256-SWWsa7asCXpcz80VNhxoePWr74QY8SP0byGSCp+nGG0=";
   };
 
-  patches = [
-    # Fix gcc-14 and clang-16 build:
-    #   https://github.com/libimobiledevice/libimobiledevice/pull/1569
-    (fetchpatch {
-      name = "fime.h.patch";
-      url = "https://github.com/libimobiledevice/libimobiledevice/commit/92256c2ae2422dac45d8648a63517598bdd89883.patch";
-      hash = "sha256-sB+wEFuXFoQnuf7ntWfvYuCgWfYbmlPL7EjW0L0F74o=";
-    })
-  ];
-
   preAutoreconf = ''
     export RELEASE_VERSION=${version}
   '';
@@ -51,6 +42,7 @@ stdenv.mkDerivation rec {
     libgcrypt
     libplist
     libtasn1
+    libtatsu
     libusbmuxd
     libimobiledevice-glue
   ];
