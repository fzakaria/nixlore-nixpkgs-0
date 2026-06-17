From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.chroma-hnswlib: fix version in setup.py
Date: Wed, 17 Jun 2026 20:52:08 +0000
Message-ID: <532778.patch.a16de1dccf36@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/a16de1dccf36e33726bba9238a84cd817cf21f29
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chroma-hnswlib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/chroma-hnswlib/default.nix b/pkgs/development/python-modules/chroma-hnswlib/default.nix
index 4deccaccc2af..85f76789a636 100644
--- a/pkgs/development/python-modules/chroma-hnswlib/default.nix
+++ b/pkgs/development/python-modules/chroma-hnswlib/default.nix
@@ -21,6 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-Fs/BuocZblMSlmP6yp+aykbs0n1AdvL3AVAQI1AnZ9o=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '__version__ = "0.7.6"' '__version__ = "${version}"'
+  '';
+
   nativeBuildInputs = [
     numpy
     pybind11
