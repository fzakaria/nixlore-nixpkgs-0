From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.woob: replace python-jose with pyjwt
Date: Wed, 25 Nov 2026 10:08:37 +0000
Message-ID: <592968.patch.1e4e39daa123@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/1e4e39daa123ac28ce011a00c0f3be38bf351dab
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef41df4c37993f0b9e19999d2b7567713c8b5082)
---
 pkgs/development/python-modules/woob/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
index 4a0f8577b589..ecae45c07018 100644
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
@@ -37,6 +37,17 @@ buildPythonPackage rec {
 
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
@@ -46,7 +57,7 @@ buildPythonPackage rec {
   dependencies = [
     babel
     python-dateutil
-    python-jose
+    pyjwt
     html2text
     lxml
     packaging
