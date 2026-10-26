From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reuse: fix build
Date: Mon, 26 Oct 2026 13:59:48 +0000
Message-ID: <579232.patch.10b635b36ca0@nixpkgs.nixlore.dev>
In-Reply-To: <579232@nixpkgs.nixlore.dev>
References: <579232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579232/commits/10b635b36ca0261d56c95594e6fedc39e8ebc296
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reuse/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index 2a726d609c72..b6acee82f9df 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -8,6 +8,7 @@
   myst-parser,
   pbr,
   sphinxcontrib-apidoc,
+  python,
 
   # dependencies
   attrs,
@@ -40,9 +41,14 @@ buildPythonPackage (finalAttrs: {
   outputs = [
     "out"
     "doc"
-    "man"
+    # "man"
   ];
 
+  postPatch = ''
+    substituteInPlace docs/conf.py \
+      --replace-fail '("https://docs.python.org/3", None)' "(\"https://docs.python.org/3\", \"$(ls ${python.doc}/share/doc/python*/html/objects.inv)\")"
+  '';
+
   build-system = [
     poetry-core
     sphinxHook
