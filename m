From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cryptography.vectors: fix build with uv_build 0.9.2
Date: Sun, 12 Oct 2025 10:14:52 +0000
Message-ID: <451290.patch.793760ff9576@nixpkgs.nixlore.dev>
In-Reply-To: <451290@nixpkgs.nixlore.dev>
References: <451290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451290/commits/793760ff9576f1942ad54540a5d23b9f752f9e74
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cryptography/vectors.nix          | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
index 0b518419f8a0..f8614e08a240 100644
--- a/pkgs/development/python-modules/cryptography/vectors.nix
+++ b/pkgs/development/python-modules/cryptography/vectors.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   cryptography,
+  fetchpatch2,
   uv-build,
 }:
 
@@ -13,6 +14,17 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/vectors";
 
+  patches = [
+    # https://github.com/NixOS/nixpkgs/pull/449568
+    (fetchpatch2 {
+      name = "uv-build.patch";
+      url = "https://github.com/pyca/cryptography/commit/5f311c1cbe09ddea6136b0bb737fb7df6df1b923.patch?full_index=1";
+      stripLen = 1;
+      includes = [ "pyproject.toml" ];
+      hash = "sha256-OdHK0OGrvOi3mS0q+v8keDLvKxtgQkDkHQSYnmC/vd4=";
+    })
+  ];
+
   build-system = [ uv-build ];
 
   # No tests included
