From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.qtile: 0.34.1 -> 0.35.0
Date: Sat, 21 Mar 2026 17:24:02 +0000
Message-ID: <501995.patch.bb6507df77a9@nixpkgs.nixlore.dev>
In-Reply-To: <501995@nixpkgs.nixlore.dev>
References: <501995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501995/commits/bb6507df77a969d09a078225c861c5acf39b43da
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtile/default.nix          | 21 ++-----------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index e7ed8e255fa8..7c5454fea78d 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   cairocffi,
   dbus-fast,
   aiohttp,
@@ -38,7 +37,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qtile";
-  version = "0.34.1";
+  version = "0.35.0";
   # nixpkgs-update: no auto update
   # should be updated alongside with `qtile-extras`
 
@@ -48,25 +47,9 @@ buildPythonPackage (finalAttrs: {
     owner = "qtile";
     repo = "qtile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PPyI+IGvHBQusVmU3D26VjYjLaa9+94KUqNwbQSzeaI=";
+    hash = "sha256-5XHzlS/Knw/VmVtnM7wToJ/F12GAa2lwdWuXBJHXnZM=";
   };
 
-  patches = [
-    # The patch below makes upstream's build script search for wayland-scanner
-    # simply in $PATH, and not via `pkg-config`. This allows us to put
-    # wayland-scanner in nativeBuildInputs and keep using `strictDeps`. See:
-    #
-    # https://github.com/qtile/qtile/pull/5726
-    #
-    # Upstream has merged the PR directly - without creating a merge commit, so
-    # using a range is required.
-    (fetchpatch {
-      name = "qtile-PR5726-wayland-scanner-pkg-config.patch";
-      url = "https://github.com/qtile/qtile/compare/f0243abee5e6b94ef92b24e99d09037a4f40272b..553845bd17f38a6d1dee763a23c1b015df894794.patch";
-      hash = "sha256-hRArLC4nQMAbT//QhQeAUL1o7OCV0zvrlJztDavI0K0=";
-    })
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
