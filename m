From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.beets-alternatives: fix a test failing with beets 2.9.0
Date: Sun, 12 Apr 2026 00:46:40 +0000
Message-ID: <509143.patch.1e645638fbcb@nixpkgs.nixlore.dev>
In-Reply-To: <509143@nixpkgs.nixlore.dev>
References: <509143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509143/commits/1e645638fbcb684091ee8555a3d51e67186bc179
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beets-alternatives/default.nix    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/beets-alternatives/default.nix b/pkgs/development/python-modules/beets-alternatives/default.nix
index 3cfc70696255..ec30ac64bade 100644
--- a/pkgs/development/python-modules/beets-alternatives/default.nix
+++ b/pkgs/development/python-modules/beets-alternatives/default.nix
@@ -32,6 +32,18 @@ buildPythonPackage rec {
     hash = "sha256-leZYXf6Oo/jAKbnJbP+rTnuRsh9P1BQXYAbthMNT60A=";
   };
 
+  patches = [
+    # Fixes a failing test, see:
+    # https://github.com/geigerzaehler/beets-alternatives/issues/212
+    (fetchpatch {
+      url = "https://github.com/geigerzaehler/beets-alternatives/commit/8b75974636897aabcf2ca75fb0987f7beb68f50f.patch";
+      hash = "sha256-lIJwuf3UklcJM4m7CO2+aNpPekHXuC5rpPVjK+kb+FQ=";
+      includes = [
+        "test/cli_test.py"
+      ];
+    })
+  ];
+
   build-system = [
     hatchling
   ];
