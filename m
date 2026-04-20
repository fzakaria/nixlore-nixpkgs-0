From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] dsq: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:20 +0000
Message-ID: <511832.patch.db75c95b6c34@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/db75c95b6c34e6e95f0076fa208aba67cdd4fb4e
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ds/dsq/package.nix b/pkgs/by-name/ds/dsq/package.nix
index 5d656846f481..e3e29f93abe4 100644
--- a/pkgs/by-name/ds/dsq/package.nix
+++ b/pkgs/by-name/ds/dsq/package.nix
@@ -7,7 +7,7 @@
   python3,
   curl,
   jq,
-  p7zip,
+  _7zz,
   dsq,
 }:
 
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     python3
     curl
     jq
-    p7zip
+    _7zz
   ];
 
   preCheck = ''
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
   checkPhase = ''
     runHook preCheck
 
-    7z e testdata/taxi.csv.7z
+    7zz e testdata/taxi.csv.7z
     cp "$GOPATH/bin/dsq" .
     python3 scripts/test.py
 
