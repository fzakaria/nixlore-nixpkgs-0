From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ydiff: migrate to pyproject
Date: Sun, 14 Jun 2026 12:42:22 +0000
Message-ID: <531648.patch.a35be32796c6@nixpkgs.nixlore.dev>
In-Reply-To: <531648@nixpkgs.nixlore.dev>
References: <531648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531648/commits/a35be32796c6953f7e62d38695e3cdcd1debea80
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ydiff/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ydiff/default.nix b/pkgs/development/python-modules/ydiff/default.nix
index 3e5fc98c2614..d63ec24f910f 100644
--- a/pkgs/development/python-modules/ydiff/default.nix
+++ b/pkgs/development/python-modules/ydiff/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pygments,
   gitMinimal,
   mercurial,
@@ -13,7 +14,7 @@
 buildPythonPackage rec {
   pname = "ydiff";
   version = "1.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ymattw";
@@ -36,6 +37,8 @@ buildPythonPackage rec {
     patchShebangs tests/*.sh
   '';
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pygments ];
 
   checkPhase = ''
