From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-cache: fix optional-dependencies
Date: Sun, 03 May 2026 12:12:33 +0000
Message-ID: <516090.patch.b58843343280@nixpkgs.nixlore.dev>
In-Reply-To: <516090@nixpkgs.nixlore.dev>
References: <516090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516090/commits/b58843343280f817c6d797c00b07ebc6422d85bc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The optional-dependencies are accessible via passthru only.
---
 pkgs/development/python-modules/requests-cache/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/requests-cache/default.nix b/pkgs/development/python-modules/requests-cache/default.nix
index 92d46c37db03..3be91dbea9cd 100644
--- a/pkgs/development/python-modules/requests-cache/default.nix
+++ b/pkgs/development/python-modules/requests-cache/default.nix
@@ -64,7 +64,7 @@ buildPythonPackage (finalAttrs: {
       orjson
       ujson
     ]
-    ++ lib.concatAttrValues (lib.removeAttrs finalAttrs.optional-dependencies [ "all" ]);
+    ++ lib.concatAttrValues (lib.removeAttrs finalAttrs.passthru.optional-dependencies [ "all" ]);
   };
 
   nativeCheckInputs = [
