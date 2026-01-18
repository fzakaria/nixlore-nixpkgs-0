From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/43] python3Packages.echo: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:58 +0000
Message-ID: <481332.patch.0b49a7770008@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/0b49a77700082d4aa7576aa79167fc2bef228eef
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/echo/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/echo/default.nix b/pkgs/development/python-modules/echo/default.nix
index be1b4d4501cc..3bbb575671e3 100644
--- a/pkgs/development/python-modules/echo/default.nix
+++ b/pkgs/development/python-modules/echo/default.nix
@@ -3,10 +3,8 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   setuptools-scm,
-  libxcrypt,
   numpy,
   qt6,
   qtpy,
@@ -37,8 +35,6 @@ buildPythonPackage rec {
     qt6.wrapQtAppsHook
   ];
 
-  buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
-
   dependencies = [
     qt6.qtconnectivity
     qt6.qtbase
