From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.testtools: Drop setuptools dependency
Date: Sat, 08 Aug 2026 19:08:04 +0000
Message-ID: <550563.patch.9ccc57d2fc08@nixpkgs.nixlore.dev>
In-Reply-To: <550563@nixpkgs.nixlore.dev>
References: <550563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550563/commits/9ccc57d2fc08c41b293a3b019b8196c122a6d0b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools isn't used, so drop it.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit b8c70d6f18afa014d22ec98ef7ca34f13ef677eb)
---
 pkgs/development/python-modules/testtools/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
index e1c2cfc6e0bf..3f98a8814778 100644
--- a/pkgs/development/python-modules/testtools/default.nix
+++ b/pkgs/development/python-modules/testtools/default.nix
@@ -7,9 +7,6 @@
   # build-system
   hatchling,
   hatch-vcs,
-
-  # dependencies
-  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -29,8 +26,6 @@ buildPythonPackage rec {
 
   pythonRemoveDeps = [ "fixtures" ];
 
-  propagatedBuildInputs = lib.optionals (pythonAtLeast "3.12") [ setuptools ];
-
   # testscenarios has a circular dependency on testtools
   doCheck = false;
 
