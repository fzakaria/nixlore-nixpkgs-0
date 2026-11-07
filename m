From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyexcel-io: fix build
Date: Sat, 07 Nov 2026 20:29:22 +0000
Message-ID: <584676.patch.22c1941e3912@nixpkgs.nixlore.dev>
In-Reply-To: <584676@nixpkgs.nixlore.dev>
References: <584676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584676/commits/22c1941e3912f58a6a666fdccfcc9b6fc6a491ad
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexcel-io/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyexcel-io/default.nix b/pkgs/development/python-modules/pyexcel-io/default.nix
index 89ac160538ea..88f35658102b 100644
--- a/pkgs/development/python-modules/pyexcel-io/default.nix
+++ b/pkgs/development/python-modules/pyexcel-io/default.nix
@@ -18,11 +18,6 @@ buildPythonPackage rec {
     hash = "sha256-UPUMj9x6Vbecht6K/TfkM3/BZeTSnIoS2k74YYVSVWI=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail 'VERSION = "0.6.7"' 'VERSION = "${version}"'
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ lml ];
