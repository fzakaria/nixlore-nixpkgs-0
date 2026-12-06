From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onlykey-cli: 1.2.10 -> 1.3.1
Date: Sun, 06 Dec 2026 20:10:56 +0000
Message-ID: <598438.patch.f9c4498fb156@nixpkgs.nixlore.dev>
In-Reply-To: <598438@nixpkgs.nixlore.dev>
References: <598438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598438/commits/f9c4498fb15620f54942c6cac3467cefe913a06f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 7457735a532235470cd75322f37f009426679d38)
---
 pkgs/by-name/on/onlykey-cli/package.nix | 48 +++++++++++++++++--------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/on/onlykey-cli/package.nix b/pkgs/by-name/on/onlykey-cli/package.nix
index 72a2023d0449..cd2016c45fb7 100644
--- a/pkgs/by-name/on/onlykey-cli/package.nix
+++ b/pkgs/by-name/on/onlykey-cli/package.nix
@@ -2,17 +2,18 @@
   lib,
   python3Packages,
   fetchPypi,
+  nodejs-slim,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "onlykey-cli";
-  version = "1.2.10";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "onlykey";
-    hash = "sha256-ZmQnyZx9YlIIxMMdZ0U2zb+QANfcwrtG7iR1LpgzmBQ=";
+    hash = "sha256-d11gAq0da3ABpFbJWb9RxWtZxy95tCkX6JcyZcKKje4=";
   };
 
   build-system = with python3Packages; [
@@ -23,25 +24,44 @@ python3Packages.buildPythonApplication rec {
     "Cython" # don't know why cython is listed as a runtime dependency, let's just remove it
   ];
 
-  dependencies = with python3Packages; [
-    aenum
-    ecdsa
-    hidapi
-    onlykey-solo-python
-    prompt-toolkit
-    pynacl
-    six
+  dependencies =
+    with python3Packages;
+    [
+      aenum
+      ecdsa
+      hidapi
+      onlykey-solo-python
+      prompt-toolkit
+      pynacl
+      six
+    ]
+    # age-plugin-onlykey is always installed, so pull in its extra as well
+    ++ [
+      cryptography
+      kyber-py
+    ];
+
+  # Importing post-quantum OpenPGP keys runs a bundled openpgp.js through node
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ nodejs-slim ])
   ];
 
   # Requires having the physical onlykey (a usb security key)
   doCheck = false;
-  pythonImportsCheck = [ "onlykey.client" ];
+  pythonImportsCheck = [
+    "onlykey.client"
+    "onlykey.age_plugin.cli"
+  ];
 
   meta = {
     description = "OnlyKey client and command-line tool";
     mainProgram = "onlykey-cli";
     homepage = "https://github.com/trustcrypto/python-onlykey";
+    changelog = "https://github.com/trustcrypto/python-onlykey/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ranfdev ];
   };
-}
+})
