From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:14 +0000
Message-ID: <512046.patch.2bd087e7a442@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/2bd087e7a4428e93c6a0e80aa10afe4e7eaa5be0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/funkwhale/package.nix | 28 ++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index 1621054bc378..92df8171347c 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -14,19 +14,21 @@
 }:
 let
   # Pin to 3.1.0 to match upstream poetry.lock, with >= 3.4 DB migration required
-  django-oauth-toolkit' = (python3.pkgs.django-oauth-toolkit.overridePythonAttrs (old: {
-    version = "3.1.0";
-    src = fetchFromGitHub {
-      owner = "django-oauth";
-      repo = "django-oauth-toolkit";
-      tag = "3.1.0";
-      hash = "sha256-c7LaB8426qjwDveec3BghqCEtPs572PTVodvLAO2CcQ=";
-    };
-    preCheck = ''
-      export DJANGO_SETTINGS_MODULE=tests.settings
-    '';
-    doCheck = true;
-  }));
+  django-oauth-toolkit' = (
+    python3.pkgs.django-oauth-toolkit.overridePythonAttrs (old: {
+      version = "3.1.0";
+      src = fetchFromGitHub {
+        owner = "django-oauth";
+        repo = "django-oauth-toolkit";
+        tag = "3.1.0";
+        hash = "sha256-c7LaB8426qjwDveec3BghqCEtPs572PTVodvLAO2CcQ=";
+      };
+      preCheck = ''
+        export DJANGO_SETTINGS_MODULE=tests.settings
+      '';
+      doCheck = true;
+    })
+  );
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "funkwhale";
