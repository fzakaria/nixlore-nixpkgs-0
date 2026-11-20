From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] reuse: set up updateScript
Date: Fri, 20 Nov 2026 15:52:48 +0000
Message-ID: <590894.patch.15afde49d2ab@nixpkgs.nixlore.dev>
In-Reply-To: <590894@nixpkgs.nixlore.dev>
References: <590894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590894/commits/15afde49d2ab343d185c484804c1cf8836e110e4
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reuse/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index 2a726d609c72..422fc09b9ec6 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -23,6 +23,8 @@
   # test dependencies
   freezegun,
   pytestCheckHook,
+
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -82,6 +84,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "reuse" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool for compliance with the REUSE Initiative recommendations";
     homepage = "https://github.com/fsfe/reuse-tool";
