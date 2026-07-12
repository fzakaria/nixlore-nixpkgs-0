From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python315.pkgs.setproctitle: Fix test
Date: Sun, 12 Jul 2026 19:43:36 +0000
Message-ID: <541162.patch.1af55185c6d8@nixpkgs.nixlore.dev>
In-Reply-To: <541162@nixpkgs.nixlore.dev>
References: <541162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541162/commits/1af55185c6d8b84062234ab14f972f664415c05e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setproctitle/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
index 46daff35a257..a4c054560438 100644
--- a/pkgs/development/python-modules/setproctitle/default.nix
+++ b/pkgs/development/python-modules/setproctitle/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   pytestCheckHook,
   procps,
@@ -20,6 +21,13 @@ buildPythonPackage rec {
     hash = "sha256-dfOdtfOXRAoCQLW307+YMsFIWRv4CupbKUxckev1oUw=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/dvarrazzo/py-setproctitle/commit/68125abf821ee6ebfb4a4eb86ffe655a4c072c9e.patch";
+      hash = "sha256-ZeY/4z7EFY9Tc4Y4T3BCyEt2Gweqts/8qwqdWT1e6BM=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
