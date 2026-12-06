From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/53] python3Packages.pyheck: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:52 +0000
Message-ID: <598188.patch.e20a9da6e80a@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/e20a9da6e80a6a38ff79f561492d1686b915c96d
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyheck/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyheck/default.nix b/pkgs/development/python-modules/pyheck/default.nix
index cb4dd01bfd0e..583de929729d 100644
--- a/pkgs/development/python-modules/pyheck/default.nix
+++ b/pkgs/development/python-modules/pyheck/default.nix
@@ -9,6 +9,7 @@
   rustc,
   rustPlatform,
   stdenv,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -43,6 +44,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyheck" ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Python bindings for heck, the Rust case conversion library";
     homepage = "https://github.com/kevinheavey/pyheck";
