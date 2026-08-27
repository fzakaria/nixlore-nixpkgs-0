From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.impacket: removed openssl legacy override
Date: Thu, 27 Aug 2026 16:50:10 +0000
Message-ID: <557103.patch.609675167e4e@nixpkgs.nixlore.dev>
In-Reply-To: <557103@nixpkgs.nixlore.dev>
References: <557103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557103/commits/609675167e4eefe68d91a9d4bfe0e1bfb20638b9
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/impacket/default.nix       | 22 -------------------
 1 file changed, 22 deletions(-)

diff --git a/pkgs/development/python-modules/impacket/default.nix b/pkgs/development/python-modules/impacket/default.nix
index 6b732b46d86b..fef60de66c75 100644
--- a/pkgs/development/python-modules/impacket/default.nix
+++ b/pkgs/development/python-modules/impacket/default.nix
@@ -14,27 +14,7 @@
   setuptools,
   pytestCheckHook,
   six,
-  writeText,
 }:
-
-let
-  opensslConf = writeText "openssl.conf" ''
-    openssl_conf = openssl_init
-
-    [openssl_init]
-    providers = provider_sect
-
-    [provider_sect]
-    default = default_sect
-    legacy = legacy_sect
-
-    [default_sect]
-    activate = 1
-
-    [legacy_sect]
-    activate = 1
-  '';
-in
 buildPythonPackage rec {
   pname = "impacket";
   version = "0.13.1";
@@ -65,8 +45,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  makeWrapperArgs = [ "--set-default OPENSSL_CONF ${opensslConf}" ];
-
   pythonImportsCheck = [
     "impacket"
     "impacket.msada_guids"
