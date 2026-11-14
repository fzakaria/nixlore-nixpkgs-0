From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysfcgal: fix darwin build
Date: Sat, 14 Nov 2026 09:21:10 +0000
Message-ID: <588039.patch.4e11be33ea96@nixpkgs.nixlore.dev>
In-Reply-To: <588039@nixpkgs.nixlore.dev>
References: <588039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588039/commits/4e11be33ea96940800b2ae024488949e3fb6b3af
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/pysfcgal/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pysfcgal/default.nix b/pkgs/development/python-modules/pysfcgal/default.nix
index c4e63331515f..36220f9755b8 100644
--- a/pkgs/development/python-modules/pysfcgal/default.nix
+++ b/pkgs/development/python-modules/pysfcgal/default.nix
@@ -25,11 +25,21 @@ buildPythonPackage (finalAttrs: {
   };
 
   patches = [
+    # Skip test_extrude_straight_skeleton_with_angles on Darwin, https://gitlab.com/sfcgal/pysfcgal/-/merge_requests/245
+    (fetchpatch {
+      url = "https://gitlab.com/sfcgal/pysfcgal/-/commit/03ab73d62209d041f05a1563682ba812509cef8b.patch";
+      hash = "sha256-y1hQRxfR7MBnGLK0LtKEHewdo6O8406noeJ3sItgmco=";
+    })
     # Fix test_boundary, https://gitlab.com/sfcgal/pysfcgal/-/merge_requests/246
     (fetchpatch {
       url = "https://gitlab.com/sfcgal/pysfcgal/-/commit/ac0f26a6860e329519ab3a1035fc5c9bc65020e4.patch";
       hash = "sha256-vehPPX4brPWOgQg5bCk9kcMj85z70/IpC8ynGdg9Lr8=";
     })
+    # Fix test_solid_split_3d, https://gitlab.com/sfcgal/pysfcgal/-/merge_requests/248
+    (fetchpatch {
+      url = "https://gitlab.com/sfcgal/pysfcgal/-/commit/0f56c0f0aaa92cc2a8542b16974ff80933cd1682.patch";
+      hash = "sha256-DtvWgJ8AqRK+bt5HVKhY02Us8Bl+AjhBQ2ob0d4knQ0=";
+    })
     # Fix test_create_from_base_class, https://gitlab.com/sfcgal/pysfcgal/-/merge_requests/249
     (fetchpatch {
       url = "https://gitlab.com/sfcgal/pysfcgal/-/commit/faae666b60e1cb03f3533d89d9c30cc8cf92b14a.patch";
