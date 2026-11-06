From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] promexplorer: 0.0.5 -> 0.1.0
Date: Fri, 06 Nov 2026 13:06:37 +0000
Message-ID: <584005.patch.14a1b8f0b404@nixpkgs.nixlore.dev>
In-Reply-To: <584005@nixpkgs.nixlore.dev>
References: <584005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584005/commits/14a1b8f0b404fc1b709803edec1210946f796b65
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove broken, fixes use of pcre
---
 pkgs/by-name/pr/promexplorer/lock.json   | 12 ++++++------
 pkgs/by-name/pr/promexplorer/package.nix |  7 ++++---
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/promexplorer/lock.json b/pkgs/by-name/pr/promexplorer/lock.json
index b4df2eff89fd..2d346c2d0815 100644
--- a/pkgs/by-name/pr/promexplorer/lock.json
+++ b/pkgs/by-name/pr/promexplorer/lock.json
@@ -2,15 +2,15 @@
   "depends": [
     {
       "method": "fetchzip",
+      "path": "/nix/store/k3sxzm7qnkgnwkrfd8hc3gkwzbayb1h1-source",
+      "rev": "99a120f7f69868b94f5d35ce7e21dd12535de70c",
+      "sha256": "0hiic5yjsaw6sgl1jzmfpm5g6a5ckzmd29c3pzg30glchn2g94sk",
+      "url": "https://github.com/johnnovak/illwill/archive/99a120f7f69868b94f5d35ce7e21dd12535de70c.tar.gz",
+      "ref": "v0.4.1",
       "packages": [
         "illwill"
       ],
-      "path": "/nix/store/3lmm3z36qn4gz7bfa209zv0pqrpm3di9-source",
-      "ref": "v0.3.2",
-      "rev": "1d12cb36ab7b76c31d2d25fa421013ecb382e625",
-      "sha256": "0f9yncl5gbdja18mrqf5ixrdgrh95k0khda923dm1jd1x1b7ar8z",
-      "srcDir": "",
-      "url": "https://github.com/johnnovak/illwill/archive/1d12cb36ab7b76c31d2d25fa421013ecb382e625.tar.gz"
+      "srcDir": ""
     }
   ]
 }
diff --git a/pkgs/by-name/pr/promexplorer/package.nix b/pkgs/by-name/pr/promexplorer/package.nix
index abf79b086c1c..5dd6a5ab6d1c 100644
--- a/pkgs/by-name/pr/promexplorer/package.nix
+++ b/pkgs/by-name/pr/promexplorer/package.nix
@@ -2,21 +2,22 @@
   lib,
   buildNimPackage,
   fetchFromGitHub,
+  openssl,
 }:
 buildNimPackage (finalAttrs: {
   pname = "promexplorer";
-  version = "0.0.5";
+  version = "0.1.0";
   src = fetchFromGitHub {
     owner = "marcusramberg";
     repo = "promexplorer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-a+9afqdgLgGf2hOWf/QsElq+CurDfE1qDmYCzodZIDU=";
+    hash = "sha256-j86NINqCNPuW8v5VcLbyvRUATN94d10xcQYAYSSPYBA=";
   };
+  buildInputs = [ openssl ];
 
   lockFile = ./lock.json;
 
   meta = {
-    broken = true; # requires pcre support, but nim only supports pcre v1
     description = "Simple tool to explore prometheus exporter metrics";
     homepage = "https://github.com/marcusramberg/promexplorer";
     license = lib.licenses.mit;
