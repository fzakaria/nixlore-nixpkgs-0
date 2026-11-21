From: "Petr Bolehovsky" <petrb@xcroco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.identify: move pytestCheckHook to nativeCheckInputs
Date: Sat, 21 Nov 2026 16:23:11 +0000
Message-ID: <591374.patch.5fe6bf25a86c@nixpkgs.nixlore.dev>
In-Reply-To: <591374@nixpkgs.nixlore.dev>
References: <591374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591374/commits/5fe6bf25a86c7cf2b26587627d9848013850e11e
X-GitHub-Login: archonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/identify/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/identify/default.nix b/pkgs/development/python-modules/identify/default.nix
index 9395ca37f998..f47adc91d56d 100644
--- a/pkgs/development/python-modules/identify/default.nix
+++ b/pkgs/development/python-modules/identify/default.nix
@@ -24,10 +24,11 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     cffi
-    pytestCheckHook
     ukkonen
   ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "identify" ];
 
   meta = {
