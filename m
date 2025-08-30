From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ledgerblue: fix by dropping unused `future` dep
Date: Sat, 30 Aug 2025 19:03:43 +0000
Message-ID: <438702.patch.dc06a0111f77@nixpkgs.nixlore.dev>
In-Reply-To: <438702@nixpkgs.nixlore.dev>
References: <438702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438702/commits/dc06a0111f776a15c951439321ab1e25670f7e9a
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ledgerblue/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ledgerblue/default.nix b/pkgs/development/python-modules/ledgerblue/default.nix
index 95c9c6cb6474..0c6fff3b708e 100644
--- a/pkgs/development/python-modules/ledgerblue/default.nix
+++ b/pkgs/development/python-modules/ledgerblue/default.nix
@@ -4,8 +4,8 @@
   bleak,
   buildPythonPackage,
   ecpy,
+  fetchpatch,
   fetchPypi,
-  future,
   hidapi,
   nfcpy,
   pillow,
@@ -33,6 +33,14 @@ buildPythonPackage rec {
     hash = "sha256-6s2V8cXik6jEg8z3UK49qVwodPbwXMIkWk7iJ7OY0rM=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "ledgerblue-no-future.patch";
+      url = "https://github.com/LedgerHQ/blue-loader-python/commit/40a9904933bbf9d9bb50f20b942215725e2f8e2c.patch";
+      hash = "sha256-6FIHeB6ReqvMKX20K33DuKk39E/FPsq59ah2Zf3Nt8I=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -42,7 +50,6 @@ buildPythonPackage rec {
 
   dependencies = [
     ecpy
-    future
     hidapi
     nfcpy
     pillow
