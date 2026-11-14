From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysqlrecon: 0.3.0 -> 0.3.1
Date: Sat, 14 Nov 2026 11:00:40 +0000
Message-ID: <588079.patch.a72221542e36@nixpkgs.nixlore.dev>
In-Reply-To: <588079@nixpkgs.nixlore.dev>
References: <588079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588079/commits/a72221542e3620f70b33a0f73371c6cbacdafd95
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Tw1sm/PySQLRecon/blob/0.3.1/CHANGELOG.md
---
 pkgs/by-name/py/pysqlrecon/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pysqlrecon/package.nix b/pkgs/by-name/py/pysqlrecon/package.nix
index 79d723567cf9..273c8c7f14c4 100644
--- a/pkgs/by-name/py/pysqlrecon/package.nix
+++ b/pkgs/by-name/py/pysqlrecon/package.nix
@@ -6,25 +6,30 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pysqlrecon";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Tw1sm";
     repo = "PySQLRecon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+pme4uOgsh6iZEL73PaR1Y55r+Z/SPEVD2QWBsnMsNs=";
+    hash = "sha256-uHtSxgCBv6NolWqxyJidCUBwNrqOlDztR/hkbvy2TEY=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.9,<0.11.0" "uv_build"
+  '';
+
   pythonRelaxDeps = [
     "impacket"
     "rich"
     "typer"
   ];
 
-  nativeBuildInputs = with python3.pkgs; [ poetry-core ];
+  build-system = with python3.pkgs; [ uv-build ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     impacket
     pycryptodome
     rich
