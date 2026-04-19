From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.funsor: fix jax 0.10.0 compatibility
Date: Sun, 19 Apr 2026 21:24:47 +0000
Message-ID: <511567.patch.3d6866c34c8c@nixpkgs.nixlore.dev>
In-Reply-To: <511567@nixpkgs.nixlore.dev>
References: <511567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511567/commits/3d6866c34c8c27ae1055a74c67d6d0a248b878b7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/funsor/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
index b82ca7614486..96c7dcd3a62e 100644
--- a/pkgs/development/python-modules/funsor/default.nix
+++ b/pkgs/development/python-modules/funsor/default.nix
@@ -49,6 +49,13 @@ buildPythonPackage rec {
     })
   ];
 
+  # TypeError: clip() got an unexpected keyword argument 'a_max'
+  postPatch = ''
+    substituteInPlace funsor/jax/ops.py \
+      --replace-fail "a_max=" "max=" \
+      --replace-fail "a_min=" "min="
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
