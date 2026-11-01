From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] nanosvg-fltk: init at unstable-2022-12-22
Date: Sun, 01 Nov 2026 15:21:25 +0000
Message-ID: <581801.patch.35d3727323ba@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/35d3727323ba6b7a23f3d517a30beef5293279f3
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't follow the Nixpkgs version numbering requirements to allow
this package to be dropped into the definition for prusa-slicer without
causing any rebuilds.
---
 pkgs/by-name/na/nanosvg-fltk/package.nix | 25 ++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/na/nanosvg-fltk/package.nix

diff --git a/pkgs/by-name/na/nanosvg-fltk/package.nix b/pkgs/by-name/na/nanosvg-fltk/package.nix
new file mode 100644
index 000000000000..4de55356b8f2
--- /dev/null
+++ b/pkgs/by-name/na/nanosvg-fltk/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+stdenv.mkDerivation {
+  pname = "nanosvg-fltk";
+  version = "unstable-2022-12-22";
+
+  src = fetchFromGitHub {
+    owner = "fltk";
+    repo = "nanosvg";
+    rev = "abcd277ea45e9098bed752cf9c6875b533c0892f";
+    hash = "sha256-WNdAYu66ggpSYJ8Kt57yEA4mSTv+Rvzj9Rm1q765HpY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Simple stupid SVG parser";
+    homepage = "https://github.com/fltk/nanosvg";
+    license = lib.licenses.zlib;
+  };
+}
