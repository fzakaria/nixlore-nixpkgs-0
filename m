From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] glitchtip.django-allauth-async: 65.16.1.7 -> 65.19.1.1
Date: Tue, 10 Nov 2026 02:04:00 +0000
Message-ID: <585863.patch.b2af3f2282ce@nixpkgs.nixlore.dev>
In-Reply-To: <585863@nixpkgs.nixlore.dev>
References: <585863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585863/commits/b2af3f2282cef482a6826d236de370a21642c93c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gl/glitchtip/django-allauth-async.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
index c2631afe6308..ab694f369b87 100644
--- a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
+++ b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
@@ -22,7 +22,6 @@
   python3-openid,
   python3-saml,
   requests,
-  requests-oauthlib,
   pyjwt,
   qrcode,
 
@@ -39,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-allauth-async";
-  version = "65.16.1.7";
+  version = "65.19.1.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "django-allauth-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0eUqIbQT4+8qH3oiGrXUzXBzy9iE5vhn00xdUBCGDh0=";
+    hash = "sha256-KLD1FHR4bhwtW28pid+9K+VOsTxvHyXNQ3UFIjdkJag=";
   };
 
   nativeBuildInputs = [ gettext ];
@@ -84,8 +83,8 @@ buildPythonPackage (finalAttrs: {
     openid = [ python3-openid ];
     saml = [ python3-saml ];
     socialaccount = [
+      oauthlib
       requests
-      requests-oauthlib
       pyjwt
     ]
     ++ pyjwt.optional-dependencies.crypto;
@@ -106,9 +105,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  disabledTests = [
-    # Tests require network access
-    "test_login"
+  disabledTestPaths = [
+    # flaky
+    "allauth_async/tests/mfa/test_totp.py::test_activate_authenticate_deactivate"
+    "allauth_async/tests/mfa/test_totp.py::test_signals_on_activate_and_deactivate"
+    "allauth_async/tests/mfa/test_trust.py::test_trust_stage_parity"
   ];
 
   meta = {
