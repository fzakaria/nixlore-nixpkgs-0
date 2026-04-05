From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/34] reproducible build
Date: Sun, 05 Apr 2026 00:29:39 +0000
Message-ID: <506802.patch.1221e3f3332e@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/1221e3f3332eee50b2ccfa12c13909d177571652
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index a2dd94673c77..8a6da3439d2a 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -52,6 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vhsBjOQgzvz6+RbPrR6rRFBXFGkWJNCFjdzWFbu1/ik=";
   };
 
+  # make build reproducible, note CMAKE_HOST_SYSTEM a read-only internal variable
+  # and we cannot override it via CMAKE variables
+  postPatch = ''
+    substituteInPlace src/H5build_settings.cmake.c.in src/libhdf5.settings.in \
+      --replace-fail "@CMAKE_HOST_SYSTEM@" ""
+  '';
+
   nativeBuildInputs = [
     removeReferencesTo
     cmake
