From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.woob: replace python-jose with pyjwt
Date: Fri, 20 Nov 2026 01:11:13 +0000
Message-ID: <590691.patch.ef41df4c3799@nixpkgs.nixlore.dev>
In-Reply-To: <590691@nixpkgs.nixlore.dev>
References: <590691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590691/commits/ef41df4c37993f0b9e19999d2b7567713c8b5082
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/woob/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
index 256c8b272e9d..a3520d1af65b 100644
--- a/pkgs/development/python-modules/woob/default.nix
+++ b/pkgs/development/python-modules/woob/default.nix
@@ -11,7 +11,7 @@
   pycountry,
   pytestCheckHook,
   python-dateutil,
-  python-jose,
+  pyjwt,
   pyyaml,
   requests,
   rich,
@@ -36,6 +36,17 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  # python-jose is marked insecure and only used to read unverified claims
+  # https://gitlab.com/woob/woob/-/work_items/869
+  postPatch = ''
+    substituteInPlace modules/caissedepargne/browser.py modules/bouygues/browser.py \
+      --replace-fail "from jose import jwt" "import jwt"
+    substituteInPlace modules/caissedepargne/browser.py \
+      --replace-fail "jwt.get_unverified_claims(self.id_token)" "jwt.decode(self.id_token, options={'verify_signature': False})"
+    substituteInPlace modules/bouygues/browser.py \
+      --replace-fail "jwt.get_unverified_claims(fragments['id_token'])" "jwt.decode(fragments['id_token'], options={'verify_signature': False})"
+  '';
+
   pythonRelaxDeps = [
     "packaging"
     "rich"
@@ -45,7 +56,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     babel
     python-dateutil
-    python-jose
+    pyjwt
     html2text
     lxml
     packaging
