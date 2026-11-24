From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd: fix build with CMake 4.5
Date: Tue, 24 Nov 2026 00:18:32 +0000
Message-ID: <592344.patch.28f5b35dc335@nixpkgs.nixlore.dev>
In-Reply-To: <592344@nixpkgs.nixlore.dev>
References: <592344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592344/commits/28f5b35dc3351677903f5dc5a9063f572b9a7992
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/openttd/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index eabb73615fab..930d224b2670 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   SDL2,
   _experimental-update-script-combinators,
   buildPackages,
@@ -81,6 +82,15 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # CMake 4.5 rejects the extra arguments to install(CODE)
+    (fetchpatch {
+      name = "install-code-doesnt-know-destination.patch";
+      url = "https://github.com/OpenTTD/OpenTTD/commit/db494a6dcff8f1778af3ab10be5a47f67f8f864c.patch";
+      hash = "sha256-JH1jY3dwtpAod7bPZObG+CzKibWkDm8f1QC2TX/NzrQ=";
+    })
+  ];
+
   postPatch =
     lib.optionalString withFluidSynth ''
       substituteInPlace src/music/fluidsynth.cpp \
