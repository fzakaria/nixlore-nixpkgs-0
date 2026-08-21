From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hikari-crescent: fix build
Date: Fri, 21 Aug 2026 21:50:01 +0000
Message-ID: <555209.patch.64a6dd9e36cc@nixpkgs.nixlore.dev>
In-Reply-To: <555209@nixpkgs.nixlore.dev>
References: <555209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555209/commits/64a6dd9e36cc7d0fe0a5040e657c45fab741415e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hikari-crescent/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/hikari-crescent/default.nix b/pkgs/development/python-modules/hikari-crescent/default.nix
index 595b68c9427c..7e884a4d2fd6 100644
--- a/pkgs/development/python-modules/hikari-crescent/default.nix
+++ b/pkgs/development/python-modules/hikari-crescent/default.nix
@@ -5,6 +5,7 @@
   poetry-core,
   hikari,
   sigparse,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   python-dotenv,
   pytest-asyncio,
@@ -31,6 +32,11 @@ buildPythonPackage (finalAttrs: {
     sigparse
   ];
 
+  nativeBuildInputs = [
+    # .dist-info/METADATA specifies version '0'
+    pyprojectVersionPatchHook
+  ];
+
   pythonImportsCheck = [ "crescent" ];
 
   nativeCheckInputs = [
