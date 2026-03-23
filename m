From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.bson: fix `meta.license`
Date: Mon, 23 Mar 2026 14:03:37 +0000
Message-ID: <502657.patch.374c4ec59ab0@nixpkgs.nixlore.dev>
In-Reply-To: <502657@nixpkgs.nixlore.dev>
References: <502657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502657/commits/374c4ec59ab050eca357fb134b1deac40aa3c563
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/py-bson/bson/blob/master/LICENSE
https://github.com/py-bson/bson/blob/master/LICENSE_APACHE
---
 pkgs/development/python-modules/bson/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bson/default.nix b/pkgs/development/python-modules/bson/default.nix
index fa0199c38f4c..2bb2f11738fd 100644
--- a/pkgs/development/python-modules/bson/default.nix
+++ b/pkgs/development/python-modules/bson/default.nix
@@ -51,7 +51,10 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "BSON codec for Python";
     homepage = "https://github.com/py-bson/bson";
-    license = lib.licenses.asl20;
+    license = [
+      lib.licenses.asl20
+      lib.licenses.bsd3
+    ];
     maintainers = with lib.maintainers; [ fab ];
   };
 })
