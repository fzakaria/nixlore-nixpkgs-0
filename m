From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathmod: fix build on darwin
Date: Sat, 15 Nov 2025 12:24:22 +0000
Message-ID: <461898.patch.0fda41922cce@nixpkgs.nixlore.dev>
In-Reply-To: <461898@nixpkgs.nixlore.dev>
References: <461898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461898/commits/0fda41922ccee0547b12ad7ac38f5769cfa9c50f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathmod/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mathmod/package.nix b/pkgs/by-name/ma/mathmod/package.nix
index 02af5659929b..42a07e274479 100644
--- a/pkgs/by-name/ma/mathmod/package.nix
+++ b/pkgs/by-name/ma/mathmod/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   libsForQt5,
 }:
 
@@ -16,7 +17,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+UR8Tk20StplyNqPDNxR0HfjAzAru4r+WtVsW81LR9c=";
   };
 
-  patches = [ ./fix-paths.patch ];
+  patches = [
+    ./fix-paths.patch
+    (fetchpatch {
+      # fix X > Y > Z comparison logic (which causes a compile error on darwin)
+      name = "fix-comparison.patch";
+      url = "https://github.com/parisolab/mathmod/commit/ddf9239f10fb0e07603297c06a23b7adeae8e323.patch";
+      hash = "sha256-jB9y3xPwlcQYRQTnqcePjAZGycC1BpWhkT1GhgVJims=";
+    })
+  ];
 
   postPatch = ''
     substituteInPlace MathMod.pro \
