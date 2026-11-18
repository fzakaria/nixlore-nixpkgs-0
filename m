From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.skytemple-files: Add patch for compatibility with pillow 13.0.0
Date: Wed, 18 Nov 2026 21:56:27 +0000
Message-ID: <590094.patch.701655a2fa2d@nixpkgs.nixlore.dev>
In-Reply-To: <590094@nixpkgs.nixlore.dev>
References: <590094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590094/commits/701655a2fa2d4098d9af2b15881699f7d9697490
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skytemple-files/default.nix            | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
index da4073032608..2770e3f8b2ef 100644
--- a/pkgs/development/python-modules/skytemple-files/default.nix
+++ b/pkgs/development/python-modules/skytemple-files/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -46,6 +47,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-s7r6wS7H19+is3CFr+dLaTiq0N/gaO/8IFknmr+OAJk=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/marius851000/skytemple-files/commit/b9ef40dc9e080b762e7e7332cfd922d893868e31.patch";
+      hash = "sha256-SNUKeAYbTHkkwFqJp97/DbNrFYpRi3bkblSUfudJpxQ=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace \
       skytemple_files/patch/arm_patcher.py \
