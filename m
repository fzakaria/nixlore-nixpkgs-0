From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.scikit-learn: relax cython constraint
Date: Thu, 08 Oct 2026 18:09:30 +0000
Message-ID: <571813.patch.84a024982b03@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/84a024982b03aaa231456b3617c0e78eb0a1b764
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-learn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 3047ad1bbc30..bd7c5dca1d1b 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage (finalAttrs: {
       "run_command('sklearn/_build_utils/version.py', check: true).stdout().strip()," \
       "'${finalAttrs.version}',"
     substituteInPlace pyproject.toml \
+      --replace-fail "cython>=3.1.2,<3.3.0" cython \
       --replace-fail "meson-python>=0.17.1,<0.20.0" meson-python \
       --replace-fail "numpy>=2,<2.5.0" numpy \
       --replace-fail "scipy>=1.10.0,<1.18.0" scipy
