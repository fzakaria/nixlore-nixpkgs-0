From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] python3Packages.bahttext: drop broken updateScript
Date: Tue, 10 Nov 2026 05:35:22 +0000
Message-ID: <585926.patch.ab943b9fb651@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/ab943b9fb651aa6a1d2417eb60c5841c5c02eb9b
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/bahttext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bahttext/default.nix b/pkgs/development/python-modules/bahttext/default.nix
index c766f413ecfe..1ed66ffb7930 100644
--- a/pkgs/development/python-modules/bahttext/default.nix
+++ b/pkgs/development/python-modules/bahttext/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   setuptools,
   unittestCheckHook,
-  unstableGitUpdater,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -25,7 +24,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "bahttext" ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  # Upstream has no tags and no commits since 2020, so there is nothing to update to
+  passthru.updateScript = null;
 
   meta = {
     description = "Convert currency numbers to Thai Baht text";
