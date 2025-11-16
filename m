From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyoprf: fix loading liboprf-noiseXK
Date: Sun, 16 Nov 2025 19:59:40 +0000
Message-ID: <462348.patch.7b1276525f38@nixpkgs.nixlore.dev>
In-Reply-To: <462348@nixpkgs.nixlore.dev>
References: <462348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462348/commits/7b1276525f3890b80ee9eadb1ef2927916a16995
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyoprf/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyoprf/default.nix b/pkgs/development/python-modules/pyoprf/default.nix
index f7f525034e79..55e4a25cb672 100644
--- a/pkgs/development/python-modules/pyoprf/default.nix
+++ b/pkgs/development/python-modules/pyoprf/default.nix
@@ -29,6 +29,9 @@ buildPythonPackage rec {
     ''
       substituteInPlace ./pyoprf/__init__.py --replace-fail \
         "ctypes.util.find_library('oprf') or ctypes.util.find_library('liboprf')" "'${lib.getLib liboprf}/lib/liboprf${soext}'"
+      substituteInPlace pyoprf/noisexk.py \
+        --replace-fail "ctypes.util.find_library('oprf-noiseXK')" "'${lib.getLib liboprf}/lib/liboprf-noiseXK${soext}'" \
+        --replace-fail "or ctypes.util.find_library('liboprf-noiseXK')" ""
     '';
 
   sourceRoot = "${src.name}/python";
