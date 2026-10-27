From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.migen: unstableGitUpdater -> nix-update-script
Date: Tue, 27 Oct 2026 14:40:01 +0000
Message-ID: <579678.patch.0b2812ef82aa@nixpkgs.nixlore.dev>
In-Reply-To: <579678@nixpkgs.nixlore.dev>
References: <579678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579678/commits/0b2812ef82aa5f61165e2c44b4ac566f2d0923e2
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assuming that migen follows a consistent release schedule going forward
---
 pkgs/development/python-modules/migen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/migen/default.nix b/pkgs/development/python-modules/migen/default.nix
index 6295e33d3825..78ec121dc6ad 100644
--- a/pkgs/development/python-modules/migen/default.nix
+++ b/pkgs/development/python-modules/migen/default.nix
@@ -5,7 +5,7 @@
   setuptools,
   colorama,
   pytestCheckHook,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "migen" ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Python toolbox for building complex digital hardware";
