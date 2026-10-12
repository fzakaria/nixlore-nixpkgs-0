From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httpx2: use backports-zstd for zstd extra
Date: Mon, 12 Oct 2026 20:42:24 +0000
Message-ID: <573359.patch.18f33a3ea8b8@nixpkgs.nixlore.dev>
In-Reply-To: <573359@nixpkgs.nixlore.dev>
References: <573359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573359/commits/18f33a3ea8b8971ec232fbc80209a2a04f542150
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/python-modules/httpx2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpx2/default.nix b/pkgs/development/python-modules/httpx2/default.nix
index 1f102c2173a8..4ce19affbd67 100644
--- a/pkgs/development/python-modules/httpx2/default.nix
+++ b/pkgs/development/python-modules/httpx2/default.nix
@@ -18,6 +18,7 @@
   idna,
 
   # optional dependencies
+  backports-zstd,
   brotli,
   brotlicffi,
   click,
@@ -26,7 +27,6 @@
   rich,
   socksio,
   wsproto,
-  zstandard,
 
   # tests
   chardet,
@@ -80,7 +80,7 @@ buildPythonPackage (finalAttrs: {
     http2 = [ h2 ];
     socks = [ socksio ];
     ws = [ wsproto ];
-    zstd = lib.optionals (pythonOlder "3.14") [ zstandard ];
+    zstd = lib.optionals (pythonOlder "3.14") [ backports-zstd ];
   };
 
   pythonImportsCheck = [
