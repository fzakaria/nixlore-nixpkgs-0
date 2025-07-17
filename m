From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-allauth: add idp-oidc to optional-dependencies
Date: Thu, 17 Jul 2025 22:58:26 +0000
Message-ID: <426230.patch.0f34ad58c998@nixpkgs.nixlore.dev>
In-Reply-To: <426230@nixpkgs.nixlore.dev>
References: <426230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426230/commits/0f34ad58c9983f9d01f42dcede9c8dcb8daf915d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-allauth/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 7de34b9ca763..1fb4dd342d5d 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -17,6 +17,7 @@
 
   # optional-dependencies
   fido2,
+  oauthlib,
   python3-openid,
   python3-saml,
   requests,
@@ -67,6 +68,10 @@ buildPythonPackage rec {
   '';
 
   optional-dependencies = {
+    idp-oidc = [
+      oauthlib
+      pyjwt
+    ] ++ pyjwt.optional-dependencies.crypto;
     mfa = [
       fido2
       qrcode
