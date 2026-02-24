From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.flatlatex: disable on python 3.14
Date: Tue, 24 Feb 2026 03:15:35 +0000
Message-ID: <493542.patch.731ad55bb4b7@nixpkgs.nixlore.dev>
In-Reply-To: <493542@nixpkgs.nixlore.dev>
References: <493542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493542/commits/731ad55bb4b7064042d3b2cafb7a81742dc8185c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flatlatex/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/flatlatex/default.nix b/pkgs/development/python-modules/flatlatex/default.nix
index 78ae40b72ee6..3cf6702109fc 100644
--- a/pkgs/development/python-modules/flatlatex/default.nix
+++ b/pkgs/development/python-modules/flatlatex/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonAtLeast,
   setuptools,
   pytestCheckHook,
   regex,
@@ -17,6 +18,8 @@ buildPythonPackage rec {
     hash = "sha256-UXDhvNT8y1K9vf8wCxS2hzBIO8RvaiqJ964rsCTk0Tk=";
   };
 
+  disabled = pythonAtLeast "3.14";
+
   build-system = [
     setuptools
   ];
