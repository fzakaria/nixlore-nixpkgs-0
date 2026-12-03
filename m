From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailman-web: replace settings deprecated by django-allauth
Date: Thu, 03 Dec 2026 18:21:26 +0000
Message-ID: <597160.patch.57026b71699a@nixpkgs.nixlore.dev>
In-Reply-To: <597160@nixpkgs.nixlore.dev>
References: <597160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597160/commits/57026b71699a3621b675d6eae1c248f24f28f3fb
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport two upstream commits that replace ACCOUNT_AUTHENTICATION_METHOD
and ACCOUNT_EMAIL_REQUIRED with ACCOUNT_LOGIN_METHODS and
ACCOUNT_SIGNUP_FIELDS. This silences the deprecation warnings that
django-allauth >= 65.5 logs on every start of mailman-web.
---
 pkgs/servers/mail/mailman/web.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
index 5a28fb793d83..9ec137c912c8 100644
--- a/pkgs/servers/mail/mailman/web.nix
+++ b/pkgs/servers/mail/mailman/web.nix
@@ -28,6 +28,19 @@ buildPythonPackage (finalAttrs: {
       includes = [ "pyproject.toml" ];
       hash = "sha256-NcXFXYJe3ve4qAGzOVZv9hBx4MTwxRtIYp1GRD1g0qw=";
     })
+    # Replace settings deprecated in django-allauth >= 65.4 and >= 65.5.
+    (fetchpatch {
+      name = "allauth-login-methods.patch";
+      url = "https://gitlab.com/mailman/mailman-web/-/commit/1af9f7c900c310b60ac17ae71e0cbb68ee97c0b9.patch";
+      includes = [ "mailman_web/settings/mailman.py" ];
+      hash = "sha256-k1BbqyU5xM+mkCwW6I/8lhrqtKWZCI9K2cCXvoVNsCQ=";
+    })
+    (fetchpatch {
+      name = "allauth-signup-fields.patch";
+      url = "https://gitlab.com/mailman/mailman-web/-/commit/3713b55989fbf0e5e79a6df64fd41cfdd3353262.patch";
+      includes = [ "mailman_web/settings/mailman.py" ];
+      hash = "sha256-4a736FCykzW4G4Gt41ycuyS5PrIfO1l8DMOyxQVpMOA=";
+    })
   ];
 
   postPatch = ''
