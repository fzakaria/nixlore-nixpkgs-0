From: "scarlet-storm" <12461256+scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add a comment that parallel tests are disabled
Date: Fri, 05 Sep 2025 06:30:04 +0000
Message-ID: <440338.patch.d625bb78e0ea@nixpkgs.nixlore.dev>
In-Reply-To: <440338@nixpkgs.nixlore.dev>
References: <440338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440338/commits/d625bb78e0ea3a7f5bfec694232f62491525b6e4
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that it's not accidentally enabled again
---
 pkgs/development/python-modules/dynaconf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
index e671b4ae4ec9..1dc439b20a69 100644
--- a/pkgs/development/python-modules/dynaconf/default.nix
+++ b/pkgs/development/python-modules/dynaconf/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage rec {
     versionCheckHook
   ];
 
+  # Parallel tests do not work as some of the tests modify env variables.
+  # pytest-xdist plugin is removed to disable parallel tests
   disabledTestPaths = [
     # import file mismatch
     # imported module 'app_test' has this __file__ attribute:
