From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opaque: fix version in python metadata
Date: Mon, 27 Jul 2026 12:04:53 +0000
Message-ID: <546274.patch.33a51a626dfc@nixpkgs.nixlore.dev>
In-Reply-To: <546274@nixpkgs.nixlore.dev>
References: <546274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546274/commits/33a51a626dfca1d5ad9638a22f89f17143b0cf2e
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #546260
---
 pkgs/development/python-modules/opaque/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/opaque/default.nix b/pkgs/development/python-modules/opaque/default.nix
index 7c9996dcf2e1..7f9b09a9fe08 100644
--- a/pkgs/development/python-modules/opaque/default.nix
+++ b/pkgs/development/python-modules/opaque/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
     ''
       substituteInPlace ./opaque/__init__.py --replace-fail \
         "ctypes.util.find_library('opaque') or ctypes.util.find_library('libopaque')" "'${lib.getLib libopaque}/lib/libopaque${soext}'"
+      substituteInPlace ./setup.py --replace-fail \
+        'version="1.0.0",' 'version="${version}",'
     '';
 
   build-system = [ setuptools ];
