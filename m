From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.unicodecsv: 0.14.1 -> 0.14.2
Date: Fri, 22 May 2026 00:54:44 +0000
Message-ID: <522859.patch.42d349298a74@nixpkgs.nixlore.dev>
In-Reply-To: <522859@nixpkgs.nixlore.dev>
References: <522859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522859/commits/42d349298a74ab8ac9cdaf3948d471b78874816b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unicodecsv/default.nix            | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/unicodecsv/default.nix b/pkgs/development/python-modules/unicodecsv/default.nix
index c23c89ae5dd4..d286eb1c12b2 100644
--- a/pkgs/development/python-modules/unicodecsv/default.nix
+++ b/pkgs/development/python-modules/unicodecsv/default.nix
@@ -1,18 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
-  version = "0.14.1";
+  version = "0.14.2";
   pname = "unicodecsv";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    sha256 = "1z7pdwkr6lpsa7xbyvaly7pq3akflbnz8gq62829lr28gl1hi301";
+  src = fetchFromGitHub {
+    owner = "jdunck";
+    repo = "python-unicodecsv";
+    tag = finalAttrs.version;
+    hash = "sha256-LBYJ7evrcKj2WsWroflyQEhFkElp6zrmG9EDrp5+onM=";
   };
 
   build-system = [ setuptools ];
