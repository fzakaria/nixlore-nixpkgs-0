From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/53] python3Packages.slixmpp: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:55 +0000
Message-ID: <598188.patch.04a9ea6c563a@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/04a9ea6c563ad7f81f47358a9e7ff5e78c601d66
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slixmpp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/slixmpp/default.nix b/pkgs/development/python-modules/slixmpp/default.nix
index 5ccb3d18885a..b0b4220c4897 100644
--- a/pkgs/development/python-modules/slixmpp/default.nix
+++ b/pkgs/development/python-modules/slixmpp/default.nix
@@ -18,6 +18,7 @@
   setuptools,
   setuptools-rust,
   setuptools-scm,
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -85,6 +86,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "slixmpp" ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Python library for XMPP";
     homepage = "https://slixmpp.readthedocs.io/";
