From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.misaka: drop
Date: Mon, 21 Sep 2026 16:53:22 +0000
Message-ID: <565604.patch.79c9799a59a9@nixpkgs.nixlore.dev>
In-Reply-To: <565604@nixpkgs.nixlore.dev>
References: <565604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565604/commits/79c9799a59a9ac11c8dae3628f323a2f693596d1
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained, unused in nixpkgs, and its source disappeared.
Part of #565384.
---
 .../python-modules/misaka/default.nix         | 31 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/misaka/default.nix

diff --git a/pkgs/development/python-modules/misaka/default.nix b/pkgs/development/python-modules/misaka/default.nix
deleted file mode 100644
index afa1f76f5646..000000000000
--- a/pkgs/development/python-modules/misaka/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-  cffi,
-}:
-buildPythonPackage rec {
-  pname = "misaka";
-  version = "2.1.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1mzc29wwyhyardclj1vg2xsfdibg2lzb7f1azjcxi580ama55wv2";
-  };
-
-  propagatedNativeBuildInputs = [ cffi ];
-
-  propagatedBuildInputs = [ cffi ];
-
-  # The tests require write access to $out
-  doCheck = false;
-
-  meta = {
-    description = "CFFI binding for Hoedown, a markdown parsing library";
-    mainProgram = "misaka";
-    homepage = "https://misaka.61924.nl";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc5015690cec..3692876325cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10899,8 +10899,6 @@ self: super: with self; {
 
   mirakuru = callPackage ../development/python-modules/mirakuru { };
 
-  misaka = callPackage ../development/python-modules/misaka { };
-
   misaki = callPackage ../development/python-modules/misaki { };
 
   misoc = callPackage ../development/python-modules/misoc { };
