From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/53] python3Packages.py-rust-stemmers: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:51 +0000
Message-ID: <598188.patch.f5cc442c3a20@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/f5cc442c3a206d271a82eb4b0f468ad4ff3b7463
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-rust-stemmers/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/py-rust-stemmers/default.nix b/pkgs/development/python-modules/py-rust-stemmers/default.nix
index a9af333fbff2..f3d55759ca59 100644
--- a/pkgs/development/python-modules/py-rust-stemmers/default.nix
+++ b/pkgs/development/python-modules/py-rust-stemmers/default.nix
@@ -7,6 +7,7 @@
   # build-system
   cargo,
   rustc,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -36,6 +37,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "py_rust_stemmers" ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "High-performance Python wrapper around the rust-stemmers library, utilizing the Snowball stemming algorithm";
     homepage = "https://github.com/qdrant/py-rust-stemmers";
