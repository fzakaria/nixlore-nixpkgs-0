From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/53] python3Packages.graspologic-native: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:46 +0000
Message-ID: <598188.patch.feb10f8d5423@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/feb10f8d542392412cb480fd9fd166241380486a
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graspologic-native/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/graspologic-native/default.nix b/pkgs/development/python-modules/graspologic-native/default.nix
index e191f6dd0022..d44ce52bd910 100644
--- a/pkgs/development/python-modules/graspologic-native/default.nix
+++ b/pkgs/development/python-modules/graspologic-native/default.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   libiconv,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -41,6 +42,8 @@ buildPythonPackage rec {
     cd packages/pyo3
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Library of rust components to add additional capability to graspologic a python library for intelligently building networks and network embeddings, and for analyzing connected data";
     homepage = "https://github.com/graspologic-org/graspologic-native";
