From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyspark: fix optional-dependencies eval
Date: Sat, 28 Feb 2026 15:24:47 +0000
Message-ID: <495233.patch.2ad471bbc3e7@nixpkgs.nixlore.dev>
In-Reply-To: <495233@nixpkgs.nixlore.dev>
References: <495233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495233/commits/2ad471bbc3e7a84404b4edb17b04dd718e22151d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/NixOS/nixpkgs/pull/491152#issuecomment-3976761911
---
 pkgs/development/python-modules/pyspark/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyspark/default.nix b/pkgs/development/python-modules/pyspark/default.nix
index 3ad86e432a60..7e4c983803ff 100644
--- a/pkgs/development/python-modules/pyspark/default.nix
+++ b/pkgs/development/python-modules/pyspark/default.nix
@@ -66,7 +66,8 @@ buildPythonPackage (finalAttrs: {
       pandas
       pyarrow
     ];
-    pipelines = finalAttrs.optional-dependencies.connect ++ finalAttrs.optional-dependencies.sql;
+    pipelines =
+      finalAttrs.passthru.optional-dependencies.connect ++ finalAttrs.passthru.optional-dependencies.sql;
     sql = [
       pandas
       pyarrow
