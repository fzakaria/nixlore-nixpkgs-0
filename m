From: "Joel Holdsworth" <joel@airwebreathe.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: 10.2.2 -> 11.0.0
Date: Sat, 25 Apr 2026 00:20:54 +0000
Message-ID: <513238.patch.9a765e3f2320@nixpkgs.nixlore.dev>
In-Reply-To: <513238@nixpkgs.nixlore.dev>
References: <513238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513238/commits/9a765e3f232036ec3ef5cb1d06dff1a741f04455
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qe/qemu/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 31515f58d636..0127107f813b 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -140,11 +140,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString nixosTestRunner "-for-vm-tests"
     + lib.optionalString toolsOnly "-utils"
     + lib.optionalString userOnly "-user";
-  version = "10.2.2";
+  version = "11.0.0";
 
   src = fetchurl {
     url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-eEspb/KcFBeqcjI6vLLS6pq5dxck9Xfc14XDsE8h4XY=";
+    hash = "sha256-wEyjYBJlPzLRHGdNNwz1KnEOfT8Ywti2PkkyBSpIVNY=";
   };
 
   depsBuildBuild = [
@@ -162,13 +162,19 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     perl
 
+  ]
+  ++ (with python3Packages; [
     # For python changes other than simple package additions, ping @dramforever for review.
     # Don't change `python3Packages` to `python3.pkgs.*`, breaks cross-compilation.
-    python3Packages.distlib
+    distlib
+    pip
     # Hooks from the python package are needed to add `$pythonPath` so
     # `python/scripts/mkvenv.py` can detect `meson` otherwise the vendored meson without patches will be used.
-    python3Packages.python
-  ]
+    python
+    qemu-qmp
+    setuptools
+    wheel
+  ])
   ++ lib.optionals gtkSupport [ wrapGAppsHook3 ]
   ++ lib.optionals enableDocs [
     python3Packages.sphinx
