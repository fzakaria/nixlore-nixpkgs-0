From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.libcst: fix build
Date: Thu, 20 Nov 2025 00:39:47 +0000
Message-ID: <463335.patch.e0e5c9358b6f@nixpkgs.nixlore.dev>
In-Reply-To: <463335@nixpkgs.nixlore.dev>
References: <463335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463335/commits/e0e5c9358b6f212cf6eb06da4ca88db95dd3ced0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on v3.14 because it expects normal pyyaml and not pyyaml-ft.

Fixes:
```
libcst> Checking runtime dependencies for libcst-1.8.6-cp314-cp314-linux_x86_64.whl
libcst>   - pyyaml not installed
```

See also: https://github.com/Instagram/LibCST/blob/v1.8.6/pyproject.toml
---
 pkgs/development/python-modules/libcst/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
index ecb9fa3e0a28..de50526c0ae0 100644
--- a/pkgs/development/python-modules/libcst/default.nix
+++ b/pkgs/development/python-modules/libcst/default.nix
@@ -3,14 +3,12 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  callPackage,
   cargo,
   hypothesmith,
+  isPy313,
   libcst,
   libiconv,
   pytestCheckHook,
-  python,
-  pythonOlder,
   pyyaml,
   pyyaml-ft,
   rustPlatform,
@@ -58,7 +56,7 @@ buildPythonPackage rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   dependencies = [
-    (if pythonOlder "3.13" then pyyaml else pyyaml-ft)
+    (if isPy313 then pyyaml-ft else pyyaml)
   ];
 
   nativeCheckInputs = [
