From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.pyecharts: disable failing test
Date: Wed, 07 Jan 2026 23:24:16 +0000
Message-ID: <477905.patch.75b04f95860a@nixpkgs.nixlore.dev>
In-Reply-To: <477905@nixpkgs.nixlore.dev>
References: <477905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477905/commits/75b04f95860afe33d4b9e025e16f4819c7cc1f66
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyecharts/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyecharts/default.nix b/pkgs/development/python-modules/pyecharts/default.nix
index d2b09be15f82..beb9c7803c5f 100644
--- a/pkgs/development/python-modules/pyecharts/default.nix
+++ b/pkgs/development/python-modules/pyecharts/default.nix
@@ -8,6 +8,7 @@
   pillow,
   prettytable,
   pytestCheckHook,
+  pythonAtLeast,
   requests,
   setuptools,
   simplejson,
@@ -52,6 +53,10 @@ buildPythonPackage rec {
     "test_render_embed_js"
     "test_display_javascript_v2"
     "test_lines3d_base"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # https://github.com/pyecharts/pyecharts/issues/2452
+    "test_wordcloud_encode_image_to_base64_os_error"
   ];
 
   meta = {
