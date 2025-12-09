From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.publicsuffix: devendor publicsuffix-list
Date: Tue, 09 Dec 2025 10:18:42 +0000
Message-ID: <469252.patch.d4bc14442b25@nixpkgs.nixlore.dev>
In-Reply-To: <469252@nixpkgs.nixlore.dev>
References: <469252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469252/commits/d4bc14442b251ff5006bb0142a50291f6cf2891c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/publicsuffix/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/publicsuffix/default.nix b/pkgs/development/python-modules/publicsuffix/default.nix
index c0f0d87477ff..8f86b316a079 100644
--- a/pkgs/development/python-modules/publicsuffix/default.nix
+++ b/pkgs/development/python-modules/publicsuffix/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   setuptools,
   pythonOlder,
+  publicsuffix-list,
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,9 @@ buildPythonPackage rec {
   postPatch = ''
     sed -i -e "/def test_fetch/i\\
     \\t@unittest.skip('requires internet')" -e "/def additional_tests():/,+1d" tests.py
+
+    rm publicsuffix/public_suffix_list.dat
+    ln -s ${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat publicsuffix/public_suffix_list.dat
   '';
 
   build-system = [ setuptools ];
