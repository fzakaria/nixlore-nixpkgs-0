From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.formatron: fix usage with newest version of pydantic
Date: Sat, 17 Jan 2026 17:42:29 +0000
Message-ID: <481101.patch.74d3202fca5d@nixpkgs.nixlore.dev>
In-Reply-To: <481101@nixpkgs.nixlore.dev>
References: <481101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481101/commits/74d3202fca5d3790ccc5cd133bcfc54641067336
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/formatron/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/formatron/default.nix b/pkgs/development/python-modules/formatron/default.nix
index 0353fc4d7b8b..185ab306b71d 100644
--- a/pkgs/development/python-modules/formatron/default.nix
+++ b/pkgs/development/python-modules/formatron/default.nix
@@ -24,6 +24,17 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    # Fix pydantic compatibility
+    # https://github.com/Dan-wanna-M/formatron/issues/35
+    substituteInPlace src/formatron/schemas/dict_inference.py \
+      --replace-fail 'typing.Type' 'Type' \
+      --replace-fail 'typing.Any' 'Any'
+
+    substituteInPlace src/formatron/schemas/json_schema.py \
+      --replace-fail 'from pydantic import typing' 'import typing'
+  '';
+
   build-system = [
     setuptools
   ];
