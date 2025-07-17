From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lasuite-meet: 0.1.28 -> 0.1.29
Date: Thu, 17 Jul 2025 18:43:30 +0000
Message-ID: <426173.patch.e05219f63921@nixpkgs.nixlore.dev>
In-Reply-To: <426173@nixpkgs.nixlore.dev>
References: <426173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426173/commits/e05219f63921f35236503f5b2ea7c5b291f3cccb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/suitenumerique/meet/compare/refs/tags/v0.1.28...refs/tags/v0.1.29

Changelog: https://github.com/suitenumerique/meet/blob/v0.1.29/CHANGELOG.md
---
 pkgs/by-name/la/lasuite-meet/package.nix |  6 ++----
 pkgs/by-name/la/lasuite-meet/pkce.patch  | 20 --------------------
 2 files changed, 2 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/la/lasuite-meet/pkce.patch

diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index 6df4b9622dbd..f68893fd80d8 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -13,14 +13,14 @@ in
 
 python.pkgs.buildPythonApplication rec {
   pname = "lasuite-meet";
-  version = "0.1.28";
+  version = "0.1.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "meet";
     tag = "v${version}";
-    hash = "sha256-zB27doGkWch3e1Lc0Q3TurQeplV7vOdzJ+G+MFZI3Og=";
+    hash = "sha256-dvAPKNsj8ZnH0eLofbkE09hXL1g8YdViX8sQ/9+4L7k=";
   };
 
   sourceRoot = "source/src/backend";
@@ -28,8 +28,6 @@ python.pkgs.buildPythonApplication rec {
   patches = [
     # Support configuration throught environment variables for SECURE_*
     ./secure_settings.patch
-    # Add PKCE option
-    ./pkce.patch
   ];
 
   build-system = with python.pkgs; [ setuptools ];
diff --git a/pkgs/by-name/la/lasuite-meet/pkce.patch b/pkgs/by-name/la/lasuite-meet/pkce.patch
deleted file mode 100644
index 968a38eb3d7b..000000000000
--- a/pkgs/by-name/la/lasuite-meet/pkce.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/meet/settings.py
-+++ b/meet/settings.py
-@@ -430,6 +430,17 @@ class Base(Configuration):
-     OIDC_RP_SCOPES = values.Value(
-         "openid email", environ_name="OIDC_RP_SCOPES", environ_prefix=None
-     )
-+    OIDC_USE_PKCE = values.BooleanValue(
-+        default=False, environ_name="OIDC_USE_PKCE", environ_prefix=None
-+    )
-+    OIDC_PKCE_CODE_CHALLENGE_METHOD = values.Value(
-+        default="S256",
-+        environ_name="OIDC_PKCE_CODE_CHALLENGE_METHOD",
-+        environ_prefix=None,
-+    )
-+    OIDC_PKCE_CODE_VERIFIER_SIZE = values.IntegerValue(
-+        default=64, environ_name="OIDC_PKCE_CODE_VERIFIER_SIZE", environ_prefix=None
-+    )
-     LOGIN_REDIRECT_URL = values.Value(
-         None, environ_name="LOGIN_REDIRECT_URL", environ_prefix=None
-     )
