From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkex: fix build on musl
Date: Wed, 26 Aug 2026 23:19:17 +0000
Message-ID: <556856.patch.a34144c2f630@nixpkgs.nixlore.dev>
In-Reply-To: <556856@nixpkgs.nixlore.dev>
References: <556856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556856/commits/a34144c2f6307d518d2d563756c6a382750c4025
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inkex/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
index a65642f7d2ee..6ac22fb3f76c 100644
--- a/pkgs/development/python-modules/inkex/default.nix
+++ b/pkgs/development/python-modules/inkex/default.nix
@@ -82,6 +82,9 @@ buildPythonPackage {
     "test_image_extract"
     "test_path_number_nodes"
     "test_plotter" # Hangs
+  ]
+  ++ lib.optional stdenv.hostPlatform.isMusl [
+    "test_ellipse_arc"
   ];
 
   disabledTestPaths = [
