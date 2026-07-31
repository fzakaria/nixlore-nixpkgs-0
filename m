From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apex: fix build
Date: Fri, 31 Jul 2026 12:28:12 +0000
Message-ID: <547739.patch.f7f95d1b3326@nixpkgs.nixlore.dev>
In-Reply-To: <547739@nixpkgs.nixlore.dev>
References: <547739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547739/commits/f7f95d1b33264890ad57c53e0db9d179881b2534
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apex/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/apex/default.nix b/pkgs/development/python-modules/apex/default.nix
index 75dc021a58f1..3e090f5b433e 100644
--- a/pkgs/development/python-modules/apex/default.nix
+++ b/pkgs/development/python-modules/apex/default.nix
@@ -75,6 +75,13 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
         --replace-fail \
           "lerp(" \
           "apex_lerp("
+    ''
+    # Upstream hardcodes `version="0.1"` in setup.py, which fails the metadata check
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          'version="0.1",' \
+          'version="${finalAttrs.version}",'
     '';
 
   env = {
