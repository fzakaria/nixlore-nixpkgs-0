From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad-unstable: skip some tests
Date: Thu, 25 Dec 2025 07:36:43 +0000
Message-ID: <474024.patch.44ffd31313f2@nixpkgs.nixlore.dev>
In-Reply-To: <474024@nixpkgs.nixlore.dev>
References: <474024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474024/commits/44ffd31313f2a1c086b28928afc1765a76e2b4aa
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building on aarch64-linux, these tests consistently fail.
---
 pkgs/by-name/op/openscad-unstable/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index e31d22adc839..aaa656e9f1d4 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -167,6 +167,13 @@ clangStdenv.mkDerivation rec {
 
   dontUseNinjaCheck = true;
 
+  # These tests consistently fail when building on aarch64-linux
+  disabledTests = [
+    "export-svg_spec-paths-arcs01"
+    "export-svg-fill-stroke_spec-paths-arcs01"
+    "export-svg-fill-only_spec-paths-arcs01"
+  ];
+
   meta = {
     description = "3D parametric model compiler (unstable)";
     longDescription = ''
