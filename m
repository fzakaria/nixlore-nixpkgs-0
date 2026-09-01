From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cross-web: fix tests with litestar 2.24
Date: Tue, 01 Sep 2026 16:48:03 +0000
Message-ID: <558849.patch.bce38aeef768@nixpkgs.nixlore.dev>
In-Reply-To: <558849@nixpkgs.nixlore.dev>
References: <558849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558849/commits/bce38aeef76842b815651a8812e6aac50ee95572
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cross-web/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cross-web/default.nix b/pkgs/development/python-modules/cross-web/default.nix
index 86e7981a9d8e..bfe5bbd41a8e 100644
--- a/pkgs/development/python-modules/cross-web/default.nix
+++ b/pkgs/development/python-modules/cross-web/default.nix
@@ -71,8 +71,10 @@ buildPythonPackage (finalAttrs: {
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pytestFlags = [
-    # Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
+    # httpx with starlette.testclient is deprecated
     "-Wignore::starlette.exceptions.StarletteDeprecationWarning"
+    # Litestar deprecated this path parameter style
+    "-Wignore::litestar.exceptions.base_exceptions.LitestarDeprecationWarning"
   ];
 
   pythonImportsCheck = [ "cross_web" ];
