From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.py-libzfs: fix gcc 14 compilation
Date: Wed, 20 Aug 2025 22:10:18 +0000
Message-ID: <435415.patch.f8aaffa8bccd@nixpkgs.nixlore.dev>
In-Reply-To: <435415@nixpkgs.nixlore.dev>
References: <435415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435415/commits/f8aaffa8bccd6d445a673a1c653f3cad4487208e
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 707cdfb7a4c04e1248109d0a8a3b5f534c432ef0)
---
 pkgs/development/python-modules/py-libzfs/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix
index b5d8e7f4ab29..c5402ff1231d 100644
--- a/pkgs/development/python-modules/py-libzfs/default.nix
+++ b/pkgs/development/python-modules/py-libzfs/default.nix
@@ -25,6 +25,12 @@ buildPythonPackage rec {
       url = "https://github.com/truenas/py-libzfs/commit/b5ffe1f1d6097df6e2f5cc6dd3c968872ec60804.patch";
       hash = "sha256-6r5hQ/o7c4vq4Tfh0l1WbeK3AuPvi+1wzkwkIn1qEes=";
     })
+    # Upstream has open PR. Debian uses the patch.
+    # https://github.com/truenas/py-libzfs/pull/277
+    (fetchpatch2 {
+      url = "https://salsa.debian.org/python-team/packages/py-libzfs/-/raw/debian/0.0+git20240510.5ae7d5e-1/debian/patches/fix-compilation-on-gcc-14.patch";
+      hash = "sha256-KLxRx2k1LQGtmzMqJe9b84ApOnIXn8ZeBZun5BAxEjc=";
+    })
   ];
 
   build-system = [ cython_0 ];
