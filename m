From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] fixup! python3Packages.sphinx-gallery: 0.21.0 -> 0.22.1
Date: Sat, 05 Dec 2026 10:00:58 +0000
Message-ID: <597870.patch.d5e756c3a7a2@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/d5e756c3a7a22190a8875224f0dc4fe4b100b945
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-gallery/default.nix        | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-gallery/default.nix b/pkgs/development/python-modules/sphinx-gallery/default.nix
index 48ad8a988381..a03c63b83024 100644
--- a/pkgs/development/python-modules/sphinx-gallery/default.nix
+++ b/pkgs/development/python-modules/sphinx-gallery/default.nix
@@ -41,6 +41,8 @@
 
   # tests
   ffmpeg,
+  optipng,
+  pypandoc,
   jupyterlite-app,
   pytestCheckHook,
 }:
@@ -115,9 +117,17 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  postPatch = ''
+    substituteInPlace sphinx_gallery/tests/test_full.py --replace-fail \
+      'thumbnail = np.asarray(Image.open(thumb_fname))' \
+      'thumbnail = np.asarray(Image.open(thumb_fname).convert("RGB"))'
+  '';
+
   nativeCheckInputs = [
     ffmpeg
-    pkgs.graphviz
+    pkgs.graphviz # TODO how to avoid `pkgs`
+    optipng
+    pypandoc
     pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.dev
