From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rustworkx: properly add numpy as a dependency
Date: Sun, 20 Jul 2025 13:06:42 +0000
Message-ID: <426921.patch.1c775182859f@nixpkgs.nixlore.dev>
In-Reply-To: <426921@nixpkgs.nixlore.dev>
References: <426921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426921/commits/1c775182859f7cc61f78d77208e89625f9a3753a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rustworkx/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rustworkx/default.nix b/pkgs/development/python-modules/rustworkx/default.nix
index d13adc7123db..714c29ea781d 100644
--- a/pkgs/development/python-modules/rustworkx/default.nix
+++ b/pkgs/development/python-modules/rustworkx/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchFromGitHub,
   buildPythonPackage,
   cargo,
@@ -10,9 +11,6 @@
   fixtures,
   networkx,
   testtools,
-  libiconv,
-  stdenv,
-  lib,
   pytestCheckHook,
 }:
 
@@ -44,7 +42,7 @@ buildPythonPackage rec {
     setuptools-rust
   ];
 
-  buildInputs = [ numpy ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [
     fixtures
