From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymysql: 1.2.3 -> 1.2.4
Date: Wed, 02 Dec 2026 19:48:39 +0000
Message-ID: <596778.patch.7de83a662305@nixpkgs.nixlore.dev>
In-Reply-To: <596778@nixpkgs.nixlore.dev>
References: <596778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596778/commits/7de83a662305621a245eabfe5d30bdce97a8498b
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out `mycli` requires pymysql 1.2.4:
<https://github.com/dbcli/mycli/commit/39557ab7f5eb8d075b64d78b74a17ae8d6431fcc>.

Seems best to get the latest version regardless, as there's a security
fix:
<https://github.com/PyMySQL/PyMySQL/blob/main/CHANGELOG.md#v124-security-fix>.

Co-Authored-By: Jakob Lechner <mail@jalr.de>
---
 pkgs/development/python-modules/pymysql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymysql/default.nix b/pkgs/development/python-modules/pymysql/default.nix
index 519ecad82c86..043be0719f4d 100644
--- a/pkgs/development/python-modules/pymysql/default.nix
+++ b/pkgs/development/python-modules/pymysql/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "pymysql";
-  version = "1.2.3";
+  version = "1.2.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pymysql";
     inherit version;
-    hash = "sha256-1bKIUpeC5TauFxhm3zyp3E9sv7PMLxjm+Df7uQ28Jis=";
+    hash = "sha256-SRVYFluOEfNkTF+c+zDMnJER/9VOU9OqkbmgogviKU8=";
   };
 
   build-system = [ setuptools ];
