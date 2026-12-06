From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/53] python3Packages.python-flirt: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:53 +0000
Message-ID: <598188.patch.35287512d386@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/35287512d38627dc9b09e157b976a282356ce9ba
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-flirt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/python-flirt/default.nix b/pkgs/development/python-modules/python-flirt/default.nix
index dc553a334dea..e0e6b7367ff7 100644
--- a/pkgs/development/python-modules/python-flirt/default.nix
+++ b/pkgs/development/python-modules/python-flirt/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   rustPlatform,
   libiconv,
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -41,6 +42,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "flirt" ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Python library for parsing, compiling, and matching Fast Library Identification and Recognition Technology (FLIRT) signatures";
     homepage = "https://github.com/williballenthin/lancelot/tree/master/pyflirt";
