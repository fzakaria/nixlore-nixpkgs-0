From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitsandbytes: specify updateScript
Date: Sun, 09 Nov 2025 01:06:29 +0000
Message-ID: <459925.patch.4d621ca6aa39@nixpkgs.nixlore.dev>
In-Reply-To: <459925@nixpkgs.nixlore.dev>
References: <459925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459925/commits/4d621ca6aa3912bac43f1efc1d1570aedbac6d7c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't update to "continuous-release_main" & co.
---
 pkgs/development/python-modules/bitsandbytes/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index 16d12a9091b7..66769216709a 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -4,6 +4,7 @@
   symlinkJoin,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
 
   cmake,
 
@@ -191,6 +192,10 @@ buildPythonPackage {
       rocmPackages
       brokenConditions # To help debug when a package is broken due to CUDA support
       ;
+
+    updateScript = gitUpdater {
+      ignoredVersions = "continuous-release.*";
+    };
   };
 
   meta = {
