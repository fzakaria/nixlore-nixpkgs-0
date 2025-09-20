From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.pyluwen: fix pyproject version misalignment
Date: Sat, 20 Sep 2025 17:40:03 +0000
Message-ID: <444714.patch.870f8bf3c60a@nixpkgs.nixlore.dev>
In-Reply-To: <444714@nixpkgs.nixlore.dev>
References: <444714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444714/commits/870f8bf3c60ae544f2ceb05be5b4d825df172a38
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyluwen/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyluwen/default.nix b/pkgs/development/python-modules/pyluwen/default.nix
index 329e5ecb898a..dad420df0e76 100644
--- a/pkgs/development/python-modules/pyluwen/default.nix
+++ b/pkgs/development/python-modules/pyluwen/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage rec {
   postPatch = ''
     cd ../$sourceRoot
     cp --no-preserve=ownership,mode ../../Cargo.lock .
+    sed -i '0,/version = /{s/version = "*.*.*"/version = "${version}"/g}' Cargo.toml
   '';
 
   nativeBuildInputs = with rustPlatform; [
