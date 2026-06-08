From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] curaengine_stable: migrate to by-name
Date: Mon, 08 Jun 2026 00:19:32 +0000
Message-ID: <529333.patch.831c33cd715f@nixpkgs.nixlore.dev>
In-Reply-To: <529333@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333/commits/831c33cd715f0698f35cfbd6d9a2a0747f55462d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/curaengine/stable.nix  | 34 -------------------
 pkgs/by-name/cu/curaengine_stable/package.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/misc/curaengine/stable.nix
 create mode 100644 pkgs/by-name/cu/curaengine_stable/package.nix

diff --git a/pkgs/applications/misc/curaengine/stable.nix b/pkgs/applications/misc/curaengine/stable.nix
deleted file mode 100644
index fcc0e6be5aaa..000000000000
--- a/pkgs/applications/misc/curaengine/stable.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "curaengine";
-  version = "15.04.6";
-
-  src = fetchFromGitHub {
-    owner = "Ultimaker";
-    repo = "CuraEngine";
-    rev = finalAttrs.version;
-    sha256 = "sha256-8V21TRSqCN+hkTlz51d5A5oK5JOwEtx+ROt8cfJBL/0=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile --replace "--static" ""
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp build/CuraEngine $out/bin/
-  '';
-
-  meta = {
-    description = "Engine for processing 3D models into 3D printing instructions";
-    mainProgram = "CuraEngine";
-    homepage = "https://github.com/Ultimaker/CuraEngine";
-    license = lib.licenses.agpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/cu/curaengine_stable/package.nix b/pkgs/by-name/cu/curaengine_stable/package.nix
new file mode 100644
index 000000000000..2e602b76a602
--- /dev/null
+++ b/pkgs/by-name/cu/curaengine_stable/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "curaengine";
+  version = "15.04.6";
+
+  src = fetchFromGitHub {
+    owner = "Ultimaker";
+    repo = "CuraEngine";
+    tag = finalAttrs.version;
+    hash = "sha256-8V21TRSqCN+hkTlz51d5A5oK5JOwEtx+ROt8cfJBL/0=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile --replace "--static" ""
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp build/CuraEngine $out/bin/
+  '';
+
+  meta = {
+    description = "Engine for processing 3D models into 3D printing instructions";
+    mainProgram = "CuraEngine";
+    homepage = "https://github.com/Ultimaker/CuraEngine";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bed7cc349ca..a1876b6c0d28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9575,8 +9575,6 @@ with pkgs;
 
   lightdm_qt = lightdm.override { withQt5 = true; };
 
-  curaengine_stable = callPackage ../applications/misc/curaengine/stable.nix { };
-
   super-slicer-beta = super-slicer.beta;
 
   super-slicer-latest = super-slicer.latest;
