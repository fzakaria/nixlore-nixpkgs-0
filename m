From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skytemple: add patch for compatibility with pillow 13.0.0
Date: Wed, 18 Nov 2026 21:56:26 +0000
Message-ID: <590094.patch.ca47e00dccbd@nixpkgs.nixlore.dev>
In-Reply-To: <590094@nixpkgs.nixlore.dev>
References: <590094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590094/commits/ca47e00dccbd51b3b6d707c5deb6b38b5ff68e59
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skytemple/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sk/skytemple/package.nix b/pkgs/by-name/sk/skytemple/package.nix
index 3b1d4d60997c..ba0b0f5776db 100644
--- a/pkgs/by-name/sk/skytemple/package.nix
+++ b/pkgs/by-name/sk/skytemple/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   gobject-introspection,
   gtk3,
   gtksourceview4,
@@ -20,6 +21,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-jdiZLDQEfYESgpe7F5X/odkgXnvjhvfFArrpt4bpPbo=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/marius851000/skytemple/commit/31fa5972543795beb28bdb41217a29a84b836e3a.patch";
+      hash = "sha256-611pilVI7+y4UAZneB6+Buk97ec3mgBSulHx4hIAriU=";
+    })
+  ];
+
   build-system = with python3Packages; [ setuptools ];
 
   buildInputs = [
