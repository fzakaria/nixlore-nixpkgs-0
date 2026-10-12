From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pytest-md-report: relax typepy
Date: Mon, 12 Oct 2026 08:37:31 +0000
Message-ID: <573108.patch.10b07d4b590b@nixpkgs.nixlore.dev>
In-Reply-To: <573108@nixpkgs.nixlore.dev>
References: <573108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573108/commits/10b07d4b590b2a6d418c8cf3cc18fb5242a875c7
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow typepy 2.0.0, which is now used on staging. Without this change
the runtime dependency check rejects typepy<2,>=1.1.1. All 47 package
tests pass with the relaxed constraint.
---
 pkgs/development/python-modules/pytest-md-report/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-md-report/default.nix b/pkgs/development/python-modules/pytest-md-report/default.nix
index 676b41729691..13f86b1be6a9 100644
--- a/pkgs/development/python-modules/pytest-md-report/default.nix
+++ b/pkgs/development/python-modules/pytest-md-report/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage rec {
     hash = "sha256-yOO38fkaDo59G5RuGyJPTzkYfaDfL4EnMTYaQ2oX9HI=";
   };
 
+  pythonRelaxDeps = [ "typepy" ];
+
   build-system = [
     setuptools
     setuptools-scm
