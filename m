From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msgspec: Fix tests & runtime behaviour on big-endian
Date: Fri, 07 Aug 2026 17:58:57 +0000
Message-ID: <550256.patch.28a8a991bacd@nixpkgs.nixlore.dev>
In-Reply-To: <550256@nixpkgs.nixlore.dev>
References: <550256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550256/commits/28a8a991bacdd580ab07ee02ccd073653d6a1812
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/msgspec/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index d990fcf7d05e..92849fbfa705 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   attrs,
   coverage,
   furo,
@@ -37,6 +38,19 @@ buildPythonPackage rec {
     hash = "sha256-mjABnKhZeLLbSQPelZmi+UKZDEIiXi3c9shC8EG6tfE=";
   };
 
+  patches = [
+    # Ext.code is backed by a long, not an int. int (with sizeof(int) < sizeof(long)) makes it return the high half
+    # of the long on big-endian, so every code turns 0 or -1 when read.
+    # Fixes TestExt suite, and runtime usage of msgpack.Ext(), on big-endian.
+    # https://github.com/msgspec/msgspec/pull/1135
+    # Remove when version >= 0.22.0
+    (fetchpatch {
+      name = "0001-msgspec-Fix-backing-type-declaration-of-Ext.code.patch";
+      url = "https://github.com/msgspec/msgspec/commit/c24bc7025cbf153edc7d32256ea1279f49f422ea.patch";
+      hash = "sha256-JypmnX55s+wbWzBDsZjsQbkqpE6Cg61GpJ9lSvNrAgY=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
