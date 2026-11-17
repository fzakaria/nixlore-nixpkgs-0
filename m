From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glitchtip.django-allauth-async: disable more flaky tests
Date: Tue, 17 Nov 2026 00:59:23 +0000
Message-ID: <589265.patch.c8633d2b1f72@nixpkgs.nixlore.dev>
In-Reply-To: <589265@nixpkgs.nixlore.dev>
References: <589265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589265/commits/c8633d2b1f72e8008902f18c181a9408bdf6c733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glitchtip/django-allauth-async.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
index ab694f369b87..72815eaffcd8 100644
--- a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
+++ b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
@@ -106,10 +106,13 @@ buildPythonPackage (finalAttrs: {
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
-    # flaky
+    # Timing sensitive TOTP codes
+    "allauth_async/tests/mfa/test_recovery_codes.py::test_generate_view_and_use_code"
     "allauth_async/tests/mfa/test_totp.py::test_activate_authenticate_deactivate"
     "allauth_async/tests/mfa/test_totp.py::test_signals_on_activate_and_deactivate"
     "allauth_async/tests/mfa/test_trust.py::test_trust_stage_parity"
+    # Racy because HMAC keys include the current second
+    "allauth_async/tests/test_email_verification.py::test_asend_confirmation_hmac"
   ];
 
   meta = {
