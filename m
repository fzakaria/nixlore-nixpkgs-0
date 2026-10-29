From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] visidata: build man pages
Date: Thu, 29 Oct 2026 07:03:53 +0000
Message-ID: <580408.patch.2f1c0c9b76e2@nixpkgs.nixlore.dev>
In-Reply-To: <580408@nixpkgs.nixlore.dev>
References: <580408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580408/commits/2f1c0c9b76e27f9fad68302547dfdb113d6941ea
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setup.py builds vd(1) via dev/mkman.sh and silently packages without
man pages when that fails, which it always did here: the script's
#!/bin/bash does not exist in the sandbox and it needs groff and
man-db. visidata in nixpkgs has therefore never shipped vd(1).

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/vi/visidata/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
index 901c8451e407..d0bc2db5e4d2 100644
--- a/pkgs/by-name/vi/visidata/package.nix
+++ b/pkgs/by-name/vi/visidata/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   python3Packages,
   fetchFromGitHub,
+  groff,
+  man-db,
 
   # dependencies
   xclip,
@@ -29,10 +31,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-Lvs8BFgHdr51MCFtTbQVK4iFUwn5b5o/L6rmMGwA5To=";
   };
 
+  postPatch = ''
+    patchShebangs dev/mkman.sh visidata/man/parse_options.py
+  '';
+
   build-system = with python3Packages; [
     setuptools
   ];
 
+  nativeBuildInputs = [
+    groff
+    man-db
+  ];
+
   dependencies =
     with python3Packages;
     [
