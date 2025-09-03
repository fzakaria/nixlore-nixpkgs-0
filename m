From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stamina: fix build, add missing test dependency
Date: Wed, 03 Sep 2025 14:13:22 +0000
Message-ID: <439866.patch.6ff6636d2104@nixpkgs.nixlore.dev>
In-Reply-To: <439866@nixpkgs.nixlore.dev>
References: <439866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439866/commits/6ff6636d210436dbb39b1404097485985f5db018
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/305655734
---
 pkgs/development/python-modules/stamina/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/stamina/default.nix b/pkgs/development/python-modules/stamina/default.nix
index 7b764abe8bcb..19a9938b40b6 100644
--- a/pkgs/development/python-modules/stamina/default.nix
+++ b/pkgs/development/python-modules/stamina/default.nix
@@ -8,6 +8,7 @@
   hatchling,
 
   tenacity,
+  dirty-equals,
   typing-extensions,
 
   anyio,
@@ -42,6 +43,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     anyio
+    dirty-equals
   ];
 
   meta = with lib; {
