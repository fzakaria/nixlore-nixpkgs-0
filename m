From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.jupyter-server: 2.20.0 -> 2.21.0
Date: Mon, 24 Aug 2026 09:34:13 +0000
Message-ID: <556004.patch.16d5ddecc911@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/16d5ddecc911fce734cbe111c1eb3bb96d381edb
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-server/default.nix          | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index db0e3f691d23..cfa5548cb5b6 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -43,7 +43,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyter-server";
-  version = "2.20.0";
+  version = "2.21.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "jupyter_server";
     inherit (finalAttrs) version;
-    hash = "sha256-tXeLozfYAVo9wrgIA+zdWsGNN5f932GlDqX7RytOvhQ=";
+    hash = "sha256-cNmhiD9X01duoX9M4GHsGnqtfvOI0AQoz7f15PACInE=";
   };
 
   build-system = [
@@ -141,5 +141,11 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.bsdOriginal;
     teams = [ lib.teams.jupyter ];
     mainProgram = "jupyter-server";
+    identifiers.cpeParts = {
+      vendor = "jupyter";
+      product = "jupyter_server";
+      version = finalAttrs.version;
+      update = "*";
+    };
   };
 })
