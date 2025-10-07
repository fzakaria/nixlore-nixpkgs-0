From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pystring: 1.1.4-unstable-2025-06-23 -> 1.1.4-unstable-2025-10-07
Date: Tue, 07 Oct 2025 14:12:36 +0000
Message-ID: <449519.patch.a712978dca99@nixpkgs.nixlore.dev>
In-Reply-To: <449519@nixpkgs.nixlore.dev>
References: <449519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449519/commits/a712978dca991b6e39feb99727a974d0d65676f2
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit also switch build system to meson since its meson build
system supports pkg-config.
---
 pkgs/by-name/py/pystring/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/py/pystring/package.nix b/pkgs/by-name/py/pystring/package.nix
index ee818255062f..fd76f2780a1f 100644
--- a/pkgs/by-name/py/pystring/package.nix
+++ b/pkgs/by-name/py/pystring/package.nix
@@ -2,21 +2,27 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  cmake,
+  meson,
+  ninja,
+  pkg-config,
 }:
 
 stdenv.mkDerivation {
   pname = "pystring";
-  version = "1.1.4-unstable-2025-06-23";
+  version = "1.1.4-unstable-2025-10-07";
 
   src = fetchFromGitHub {
     owner = "imageworks";
     repo = "pystring";
-    rev = "02ef1186d6b77bc35f385bd4db2da75b4736adb7";
-    hash = "sha256-M0/nDxeRo8NBQ3/SvBc0i5O4ImIP/A8ry/jA27dLybg=";
+    rev = "a09708a4870db7862e1a1aa42658c8e6e36547e7";
+    hash = "sha256-S43OkXcOCzPds2iDLunqg9a1zOiODo2dB9ReuOfe7Bw=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
 
   doCheck = true;
 
