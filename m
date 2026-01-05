From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] python3Packages.snappy-manifolds: add updateScript
Date: Mon, 05 Jan 2026 23:19:11 +0000
Message-ID: <477313.patch.4200a820c242@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313/commits/4200a820c2420526d9414567702f1c575ec8700c
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snappy-manifolds/default.nix           | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/snappy-manifolds/default.nix b/pkgs/development/python-modules/snappy-manifolds/default.nix
index 277924130b7f..d9d1fe69baa4 100644
--- a/pkgs/development/python-modules/snappy-manifolds/default.nix
+++ b/pkgs/development/python-modules/snappy-manifolds/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -21,6 +22,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "snappy_manifolds" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "(.*)_as_released"
+    ];
+  };
+
   meta = {
     description = "Database of snappy manifolds";
     changelog = "https://github.com/3-manifolds/snappy_manifolds/releases/tag/${src.tag}";
