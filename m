From: "sergioahp" <sergioahp@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytensor: add setuptools runtime dependency
Date: Fri, 16 Jan 2026 11:58:12 +0000
Message-ID: <480676.patch.2c1ae5e61c18@nixpkgs.nixlore.dev>
In-Reply-To: <480676@nixpkgs.nixlore.dev>
References: <480676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480676/commits/2c1ae5e61c18c63760a66be08840b464068c50f3
X-GitHub-Login: sergioahp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyTensor imports setuptools at runtime during JIT/C compilation:
- pytensor/link/c/cmodule.py imports setuptools._distutils.sysconfig
- pytensor/link/c/exceptions.py imports setuptools.errors

Upstream declares setuptools>=59.0.0 in dependencies:
https://github.com/pymc-devs/pytensor/blob/a314476f233f2c771a1f9d75ddf4959dbb2d5646/pyproject.toml#L50

Without this, python3.withPackages environments fail at runtime with:
ModuleNotFoundError: No module named 'setuptools'

Fixes runtime import errors when using pytensor or packages that depend on it (e.g., pymc).
---
 pkgs/development/python-modules/pytensor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 2180cb70247f..c989e510ec86 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -61,6 +61,7 @@ buildPythonPackage rec {
     numba
     numpy
     scipy
+    setuptools
   ];
 
   nativeCheckInputs = [
