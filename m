From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.aiotarfile: fix version in Cargo.toml
Date: Wed, 17 Jun 2026 20:51:21 +0000
Message-ID: <532778.patch.6ac3a34121e7@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/6ac3a34121e7da64375c9749e188b4d50653f5c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiotarfile/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/aiotarfile/default.nix b/pkgs/development/python-modules/aiotarfile/default.nix
index 6234535a9836..4008a15e1e1b 100644
--- a/pkgs/development/python-modules/aiotarfile/default.nix
+++ b/pkgs/development/python-modules/aiotarfile/default.nix
@@ -7,6 +7,7 @@
   cargo,
   rustc,
   rustPlatform,
+  semver,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,15 @@ buildPythonPackage rec {
     hash = "sha256-Yf6N615X9ZB+HDp3xehMc3kjKbdsSbIJrqARRXwCRDQ=";
   };
 
+  postPatch = ''
+    patchShebangs release.py
+    ./release.py finalize
+  '';
+
+  build-system = [
+    semver # required for release.py
+  ];
+
   nativeBuildInputs = [
     cargo
     rustPlatform.cargoSetupHook
