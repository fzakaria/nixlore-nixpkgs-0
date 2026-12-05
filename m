From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.jupyterlite-core: make paths writable
Date: Sat, 05 Dec 2026 10:00:57 +0000
Message-ID: <597870.patch.28d72dba156b@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/28d72dba156ba559a02e5df997edaf3264d0d1dc
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/jupyterlite-core/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterlite-core/default.nix b/pkgs/development/python-modules/jupyterlite-core/default.nix
index a7522a48394c..7cc8dd8c8407 100644
--- a/pkgs/development/python-modules/jupyterlite-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-core/default.nix
@@ -37,6 +37,13 @@ buildPythonPackage (finalAttrs: {
     pycparser
   ];
 
+  postPatch = ''
+    substituteInPlace jupyterlite_core/addons/base.py \
+      --replace-fail "import shutil" "import shutil, stat" \
+      --replace-fail "self.maybe_timestamp(dest)" \
+        "[os.chmod(p, p.stat().st_mode | stat.S_IWUSR) for p in ([dest, *dest.rglob('*')] if dest.is_dir() else [dest])]; self.maybe_timestamp(dest)"
+  '';
+
   # upstream has no tests
   doCheck = false;
 
