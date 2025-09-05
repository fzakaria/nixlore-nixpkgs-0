From: "scarlet-storm" <12461256+scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dynaconf: Fix spurious failures
Date: Fri, 05 Sep 2025 06:30:03 +0000
Message-ID: <440338.patch.ae77928053dc@nixpkgs.nixlore.dev>
In-Reply-To: <440338@nixpkgs.nixlore.dev>
References: <440338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440338/commits/ae77928053dc309a64bd84f2404767a5e4540d96
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests can't be run in parallel as some of them modify
env variables. Remove pytest-xdist plugin, so that we don't
have spurious build failures
---
 pkgs/development/python-modules/dynaconf/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
index 8cf0598eda73..e671b4ae4ec9 100644
--- a/pkgs/development/python-modules/dynaconf/default.nix
+++ b/pkgs/development/python-modules/dynaconf/default.nix
@@ -14,7 +14,6 @@
   ipython,
   pytest-cov-stub,
   pytest-mock,
-  pytest-xdist,
   pytestCheckHook,
   python-dotenv,
   radon,
@@ -50,7 +49,6 @@ buildPythonPackage rec {
     ipython
     pytest-cov-stub
     pytest-mock
-    pytest-xdist
     pytestCheckHook
     python-dotenv
     radon
