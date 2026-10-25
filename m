From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyp: fix tests with Python 3.14
Date: Sun, 25 Oct 2026 09:14:28 +0000
Message-ID: <578697.patch.d4396ed417b5@nixpkgs.nixlore.dev>
In-Reply-To: <578697@nixpkgs.nixlore.dev>
References: <578697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578697/commits/d4396ed417b54a58ef638b41277cdc577e371b50
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 adds __annotate__ and __conditional_annotations__ to the
exec locals, which test_find_names didn't expect. Apply the upstream
fix.

https://hydra.nixos.org/build/349715503

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/py/pyp/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
index 46ce80a0b503..2a389fec6e21 100644
--- a/pkgs/by-name/py/pyp/package.nix
+++ b/pkgs/by-name/py/pyp/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
 
   # tests
   addBinToPathHook,
@@ -23,6 +24,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-u9yxjYNQrtYtFtUh5tTJ1mGmGB+Ry+FRupli8RzRu3c=";
   };
 
+  patches = [
+    # Fix test_find_names on Python 3.14
+    (fetchpatch {
+      url = "https://github.com/hauntsaninja/pyp/commit/536464aad4752aac3d43d253139c7761bda076d3.patch";
+      hash = "sha256-TUXTkpBTrlns/ItLxTQvkssTEtbCwaAQMh5NfIjrTeE=";
+    })
+  ];
+
   build-system = with python3Packages; [
     flit-core
   ];
