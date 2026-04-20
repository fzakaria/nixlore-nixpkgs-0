From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tensorflow-datasets: fix mlcroissant 1.1.0 compatibility
Date: Mon, 20 Apr 2026 10:23:15 +0000
Message-ID: <511707.patch.25f11f8eeccd@nixpkgs.nixlore.dev>
In-Reply-To: <511707@nixpkgs.nixlore.dev>
References: <511707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511707/commits/25f11f8eeccdc0c09a42fabe1133f24649c9f1d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow-datasets/default.nix     | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
index 6de4478928a9..5dde0d7682e1 100644
--- a/pkgs/development/python-modules/tensorflow-datasets/default.nix
+++ b/pkgs/development/python-modules/tensorflow-datasets/default.nix
@@ -93,6 +93,16 @@ buildPythonPackage (finalAttrs: {
           "elif field.label == field.LABEL_REPEATED:" \
           "elif hasattr(field_value, 'extend'):"
     ''
+    # mlcroissant 1.1.0 requires leaf fields to define `source` or `value`
+    + ''
+      substituteInPlace tensorflow_datasets/core/utils/croissant_utils_test.py \
+        --replace-fail \
+          "references=mlc.Source(field='splits/name')," \
+          "references=mlc.Source(field='splits/name'), source=mlc.Source(field='splits/name')," \
+        --replace-fail \
+          "references=mlc.Source(field='labels/label')," \
+          "references=mlc.Source(field='labels/label'), source=mlc.Source(field='labels/label'),"
+    ''
     # TypeError: only 0-dimensional arrays can be converted to Python scalars
     + ''
       substituteInPlace tensorflow_datasets/datasets/smallnorb/smallnorb_dataset_builder.py \
