From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.gssapi: 1.11.1 -> 1.12.0
Date: Tue, 17 Nov 2026 09:43:04 +0000
Message-ID: <589427.patch.0c2230ae5d68@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/0c2230ae5d6864ff31c489153348c8840e2b486e
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pythongssapi/python-gssapi/releases/tag/v1.12.0
---
 pkgs/development/python-modules/gssapi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gssapi/default.nix b/pkgs/development/python-modules/gssapi/default.nix
index 55d9a934e29d..95ff9ebf5422 100644
--- a/pkgs/development/python-modules/gssapi/default.nix
+++ b/pkgs/development/python-modules/gssapi/default.nix
@@ -22,19 +22,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gssapi";
-  version = "1.11.1";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pythongssapi";
     repo = "python-gssapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E9rX5/7jTFR4nZ7ww2B083Tlz5vwl00yhakBQg75WZs=";
+    hash = "sha256-LgIHMpMallfj5Or3f998jY9WvP9Ic6r5/EM5IbTuYEw=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "Cython == 3.2.4" Cython
+      --replace-fail "Cython == 3.3.0" Cython
     substituteInPlace setup.py \
       --replace-fail 'get_output(f"{kc} gssapi --prefix")' '"${lib.getDev krb5-c}"'
   '';
