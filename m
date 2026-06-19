From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] wip: fiduswriter: enable packaged dependencies
Date: Fri, 19 Jun 2026 10:45:22 +0000
Message-ID: <533259.patch.0af2f1f8bb0b@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/0af2f1f8bb0b7eb1c5f152f5f6d5659ceb7a39ad
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiduswriter/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fi/fiduswriter/package.nix b/pkgs/by-name/fi/fiduswriter/package.nix
index a20be5723b53..b6474d099649 100644
--- a/pkgs/by-name/fi/fiduswriter/package.nix
+++ b/pkgs/by-name/fi/fiduswriter/package.nix
@@ -32,22 +32,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
     channels
     granian
     servestatic
-    django_5
+    django
     django-allauth
     django-axes
-    # django-avatar
+    django-avatar
     django-otp
     pyotp
     qrcode
-    # django-js-error-hook
-    # django-npm-mjs
-    # django-loginas
+    django-js-error-hook
+    django-npm-mjs
+    django-loginas
     httpx
     httpx-ws
     pillow
     python-magic
     prosemirror
-    # prosemirror-rs
+    prosemirror-rs
     watchdog
     autobahn
   ];
@@ -98,9 +98,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   pythonRelaxDeps = [
+    "django"
+    "django-avatar"
+    "django-loginas"
     "granian"
-    "pyotp"
     "httpx-ws"
+    "pyotp"
   ];
 
   pythonImportsCheck = [
