From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.plopp: fix test failures
Date: Tue, 28 Jul 2026 10:42:46 +0000
Message-ID: <546622.patch.1d00f7ae8b9a@nixpkgs.nixlore.dev>
In-Reply-To: <546622@nixpkgs.nixlore.dev>
References: <546622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546622/commits/1d00f7ae8b9a5bdfa415bfc8900181b4558ed821
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plopp/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/plopp/default.nix b/pkgs/development/python-modules/plopp/default.nix
index 8ffb00e0f523..d6f95cefdfa7 100644
--- a/pkgs/development/python-modules/plopp/default.nix
+++ b/pkgs/development/python-modules/plopp/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pythonAtLeast,
 
   # build-system
@@ -46,6 +47,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TpoTOzdD8N9IcATmMRTfbSSBWwosxCW+MBa5MDtabf8=";
   };
 
+  patches = [
+    # Fixes test failures: https://github.com/scipp/plopp/pull/592
+    (fetchpatch {
+      url = "https://github.com/scipp/plopp/commit/4d2aac82d9ac42f5b74b4e12de689a627e1fc457.patch";
+      hash = "sha256-Kec+AQrwCNE8X/EfUzXMZIxD8puVbmrR3y6J7EThBlk=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
