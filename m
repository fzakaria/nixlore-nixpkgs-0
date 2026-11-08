From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-harvest: fix build with setuptools 83
Date: Sun, 08 Nov 2026 10:41:12 +0000
Message-ID: <584898.patch.944803472f49@nixpkgs.nixlore.dev>
In-Reply-To: <584898@nixpkgs.nixlore.dev>
References: <584898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584898/commits/944803472f49e3336e0a588b3fbbb516791d49a5
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/pytest-harvest/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-harvest/default.nix b/pkgs/development/python-modules/pytest-harvest/default.nix
index c549153b4e4b..0fe36b5af2ae 100644
--- a/pkgs/development/python-modules/pytest-harvest/default.nix
+++ b/pkgs/development/python-modules/pytest-harvest/default.nix
@@ -31,6 +31,11 @@ buildPythonPackage rec {
   postPatch = ''
     echo "version = '${version}'" > pytest_harvest/_version.py
 
+    substituteInPlace setup.py \
+      --replace-fail "import pkg_resources" "" \
+      --replace-fail 'pkg_resources.require("setuptools>=39.2")' "" \
+      --replace-fail 'pkg_resources.require("setuptools_scm")' ""
+
     substituteInPlace pytest_harvest/tests/test_lazy_and_harvest.py \
       --replace-fail "from distutils.version import LooseVersion" "from packaging.version import parse" \
       --replace-fail "LooseVersion" "parse"
