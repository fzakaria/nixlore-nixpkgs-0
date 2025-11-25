From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pytask: remove tomli
Date: Tue, 25 Nov 2025 22:22:19 +0000
Message-ID: <465074.patch.0795377af423@nixpkgs.nixlore.dev>
In-Reply-To: <465074@nixpkgs.nixlore.dev>
References: <465074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465074/commits/0795377af4233562aeb72e10a9765db88a971d39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytask/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
index b47606a95133..4143418bf728 100644
--- a/pkgs/development/python-modules/pytask/default.nix
+++ b/pkgs/development/python-modules/pytask/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   hatchling,
   hatch-vcs,
@@ -22,8 +21,8 @@
   pytest-xdist,
   syrupy,
   git,
-  tomli,
 }:
+
 buildPythonPackage rec {
   pname = "pytask";
   version = "0.5.7";
@@ -52,8 +51,7 @@ buildPythonPackage rec {
     rich
     sqlalchemy
     universal-pathlib
-  ]
-  ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
