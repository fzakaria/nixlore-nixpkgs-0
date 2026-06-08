From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.colanderalchemy: migrate to pyproject
Date: Mon, 08 Jun 2026 12:55:29 +0000
Message-ID: <529518.patch.786442d5966a@nixpkgs.nixlore.dev>
In-Reply-To: <529518@nixpkgs.nixlore.dev>
References: <529518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529518/commits/786442d5966acde187691426da069102d2991e59
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/colanderalchemy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colanderalchemy/default.nix b/pkgs/development/python-modules/colanderalchemy/default.nix
index 78dfa0330163..8db61b9026db 100644
--- a/pkgs/development/python-modules/colanderalchemy/default.nix
+++ b/pkgs/development/python-modules/colanderalchemy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   colander,
   sqlalchemy,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "colanderalchemy";
   version = "0.3.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
@@ -17,7 +18,9 @@ buildPythonPackage rec {
     sha256 = "006wcfch2skwvma9bq3l06dyjnz309pa75h1rviq7i4pd9g463bl";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     colander
     sqlalchemy
   ];
