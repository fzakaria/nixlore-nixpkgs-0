From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] fixup! python3Packages.jupyterlite-core: make paths writable
Date: Sat, 05 Dec 2026 10:01:03 +0000
Message-ID: <597870.patch.c6bd03e53878@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/c6bd03e538783e5d8e39d440d0a71c0fdd1d68a5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterlite-core/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupyterlite-core/default.nix b/pkgs/development/python-modules/jupyterlite-core/default.nix
index 7cc8dd8c8407..bb85dcd26e80 100644
--- a/pkgs/development/python-modules/jupyterlite-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-core/default.nix
@@ -38,10 +38,11 @@ buildPythonPackage (finalAttrs: {
   ];
 
   postPatch = ''
+    # Files copied from the Nix store inherit read-only permissions, breaking subsequent writes/removals
     substituteInPlace jupyterlite_core/addons/base.py \
       --replace-fail "import shutil" "import shutil, stat" \
       --replace-fail "self.maybe_timestamp(dest)" \
-        "[os.chmod(p, p.stat().st_mode | stat.S_IWUSR) for p in ([dest, *dest.rglob('*')] if dest.is_dir() else [dest])]; self.maybe_timestamp(dest)"
+        "[os.chmod(p, p.stat().st_mode | stat.S_IWUSR) for p in ([dest, *dest.rglob('*')] if dest.is_dir() else [dest]) if not p.is_symlink()]; self.maybe_timestamp(dest)"
   '';
 
   # upstream has no tests
