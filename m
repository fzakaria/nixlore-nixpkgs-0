From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wokkel: fix build
Date: Fri, 10 Jul 2026 06:35:07 +0000
Message-ID: <540224.patch.bd630414b131@nixpkgs.nixlore.dev>
In-Reply-To: <540224@nixpkgs.nixlore.dev>
References: <540224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540224/commits/bd630414b131db548ed9d1e6772d1ee98a6f3b92
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/wokkel/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/wokkel/default.nix b/pkgs/development/python-modules/wokkel/default.nix
index 567610a1624a..220d03a9cfb5 100644
--- a/pkgs/development/python-modules/wokkel/default.nix
+++ b/pkgs/development/python-modules/wokkel/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   setuptools,
   incremental,
   python-dateutil,
@@ -24,6 +25,14 @@ buildPythonPackage rec {
     # Fixes compat with current-day twisted
     # https://github.com/ralphm/wokkel/pull/32 with all the CI & doc changes excluded
     ./0001-Remove-py2-compat.patch
+
+    # Fix test failure with Twisted >= 26
+    # https://github.com/ralphm/wokkel/issues/33
+    (fetchpatch2 {
+      name = "fix-test-for-twisted-26.patch";
+      url = "https://salsa.debian.org/python-team/packages/wokkel/-/raw/f9425d127449a47a7578a01a1b802b7b26b0677f/debian/patches/fix-test-for-twisted-26.patch";
+      hash = "sha256-gyVKKqDCFFXyA5LG0q2p8SWIh9DJCUkdK6slOaYsAw0=";
+    })
   ];
 
   postPatch = ''
