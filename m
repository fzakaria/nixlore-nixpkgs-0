From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysmart: patch to support chardet v6
Date: Wed, 19 Aug 2026 07:06:34 +0000
Message-ID: <554203.patch.2a5693d608d5@nixpkgs.nixlore.dev>
In-Reply-To: <554203@nixpkgs.nixlore.dev>
References: <554203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554203/commits/2a5693d608d51f5d5169c507f1780214615604c1
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysmart/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pysmart/default.nix b/pkgs/development/python-modules/pysmart/default.nix
index 19c133de0789..8c6b2ac228cf 100644
--- a/pkgs/development/python-modules/pysmart/default.nix
+++ b/pkgs/development/python-modules/pysmart/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   chardet,
   humanfriendly,
   pytestCheckHook,
@@ -21,6 +22,14 @@ buildPythonPackage rec {
     hash = "sha256-A3SqSo7dUiHB3twlVxNb+7CWki1AZdxlYMQWDwCb9QQ=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "chardet-v6-compat.patch";
+      url = "https://github.com/truenas/py-SMART/commit/5ace5d1092120ea98025414754394b54970a2050.patch?full_index=1";
+      hash = "sha256-vIQ14AToRQjTiz6h0nYdtqpXSdOqlNCTnT77acF+W0s=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pySMART/utils.py \
       --replace "which('smartctl')" '"${smartmontools}/bin/smartctl"'
