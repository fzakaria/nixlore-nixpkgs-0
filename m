From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xorg-autoconf: add update script
Date: Mon, 18 Aug 2025 09:17:07 +0000
Message-ID: <434682.patch.40744d514fc6@nixpkgs.nixlore.dev>
In-Reply-To: <434682@nixpkgs.nixlore.dev>
References: <434682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434682/commits/40744d514fc6e1a7c3ecfbbace7fe79c0220af0a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorg-autoconf/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xo/xorg-autoconf/package.nix b/pkgs/by-name/xo/xorg-autoconf/package.nix
index 6a42c592c5c0..490aa21f2952 100644
--- a/pkgs/by-name/xo/xorg-autoconf/package.nix
+++ b/pkgs/by-name/xo/xorg-autoconf/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   autoreconfHook,
   fetchFromGitLab,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "util-macros-";
+      ignoredVersions = "1_0_2";
+    };
+  };
+
   meta = with lib; {
     description = "GNU autoconf macros shared across X.Org projects";
     homepage = "https://gitlab.freedesktop.org/xorg/util/macros";
