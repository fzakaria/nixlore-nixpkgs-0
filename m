From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frr: patch to support libyang 6
Date: Fri, 27 Nov 2026 21:41:34 +0000
Message-ID: <594350.patch.86c016fda680@nixpkgs.nixlore.dev>
In-Reply-To: <594350@nixpkgs.nixlore.dev>
References: <594350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594350/commits/86c016fda68038fc1a81264120bcf4246f75dbf6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 348b57f3bdf23128554427687d38a736fe2346b1)
---
 pkgs/by-name/fr/frr/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
index 5220e02b735a..c5e64dac6e5f 100644
--- a/pkgs/by-name/fr/frr/package.nix
+++ b/pkgs/by-name/fr/frr/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
+  fetchpatch2,
 
   # build time
   autoreconfHook,
@@ -91,6 +91,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TnQLkzh9K3C9HBVORCdFRGgR+zLm+/V0+zwdwpKEUNs=";
   };
 
+  patches = [
+    # For libyang 6 support.
+    (fetchpatch2 {
+      url = "https://patch-diff.githubusercontent.com/raw/FRRouting/frr/pull/21459.patch?full_index=1";
+      hash = "sha256-YxxH4FfbTNA/C4OaqjAyP7C+vnhm/k3muNhs6aPd844=";
+    })
+    # For libyang 6 support.
+    (fetchpatch2 {
+      url = "https://patch-diff.githubusercontent.com/raw/FRRouting/frr/pull/23988.patch?full_index=1";
+      hash = "sha256-aa/lt82Ob7peMxf7RBvpSsgF/osm5N0JpyMs/KVlqcw=";
+    })
+  ];
   # Without the std explicitly set, we may run into abseil-cpp
   # compilation errors.
   env.CXXFLAGS = "-std=gnu++23";
