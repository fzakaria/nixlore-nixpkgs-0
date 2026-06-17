From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] python3Packages.lacme: enable pytest suite (skip darwin)
Date: Wed, 17 Jun 2026 10:04:26 +0000
Message-ID: <532604.patch.934adceeeed5@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/934adceeeed53d0edbfb76a7de730a704ef068e5
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lacme/default.nix          | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/python-modules/lacme/default.nix b/pkgs/development/python-modules/lacme/default.nix
index ec42db7c4187..a920684245d0 100644
--- a/pkgs/development/python-modules/lacme/default.nix
+++ b/pkgs/development/python-modules/lacme/default.nix
@@ -1,11 +1,18 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   hatchling,
   cryptography,
   httpx2,
   idna,
+  anyio,
+  fastapi,
+  hypothesis,
+  prometheus-client,
+  pytestCheckHook,
+  starlette,
 }:
 
 buildPythonPackage rec {
@@ -26,8 +33,21 @@ buildPythonPackage rec {
     idna
   ];
 
+  nativeCheckInputs = [
+    anyio
+    fastapi
+    hypothesis
+    prometheus-client
+    pytestCheckHook
+    starlette
+  ];
+
   pythonImportsCheck = [ "lacme" ];
 
+  # Python 3.14 on Darwin crashes in libffi trampoline table allocation when
+  # truststore._macos imports ctypes.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   meta = {
     description = "A lightweight ACME client for Python";
     homepage = "https://github.com/turnstonelabs/lacme";
