From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] pretix: 2026.6.1 -> 2026.7.0
Date: Thu, 30 Jul 2026 21:39:05 +0000
Message-ID: <547559.patch.309a4fef2f06@nixpkgs.nixlore.dev>
In-Reply-To: <547559@nixpkgs.nixlore.dev>
References: <547559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547559/commits/309a4fef2f06a6922da4dddb0e285e94886351e1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20260729-release-2026-7-0/
---
 pkgs/by-name/pr/pretix/package.nix                   | 11 ++++++++---
 pkgs/by-name/pr/pretix/test_startup_pythonpath.patch | 11 +++++++++++
 2 files changed, 19 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/pr/pretix/test_startup_pythonpath.patch

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 924e6c33e086..7c72958dee31 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -55,20 +55,24 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pretix";
-  version = "2026.6.1";
+  version = "2026.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P8anV87K/UFOCztGz8iNb5NbmAC3JkFqAm8vKXkr0qY=";
+    hash = "sha256-ozgsveEstgX3Wy24EaYhpbTUQrwbm+cIWFE0F2YIqfw=";
   };
 
   patches = [
     # Discover pretix.plugin entrypoints during build and add them into
     # INSTALLED_APPS, so that their static files are collected.
     ./plugin-build.patch
+
+    # [2026.7.0] Inherit PYTHONPATH in test that tries starting Pretix with a
+    # naked interpreter.
+    ./test_startup_pythonpath.patch
   ];
 
   postPatch = ''
@@ -88,7 +92,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-DJCvNcgDIY71Q9qg4Ng7SAM9i9wHhHOdJonpt5t/Xx8=";
+    hash = "sha256-3sF6TmzDBu3UJASNaPL6zkJNRCHZIHzFTjJWmfkMeAo=";
   };
 
   nativeBuildInputs = [
@@ -135,6 +139,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       django-oauth-toolkit
       django-otp
       django-phonenumber-field
+      django-querytagger
       django-redis
       django-scopes
       django-statici18n
diff --git a/pkgs/by-name/pr/pretix/test_startup_pythonpath.patch b/pkgs/by-name/pr/pretix/test_startup_pythonpath.patch
new file mode 100644
index 000000000000..2105d2ac010d
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/test_startup_pythonpath.patch
@@ -0,0 +1,11 @@
+diff --git a/src/tests/test_startup.py b/src/tests/test_startup.py
+index 9234696f6..9fe910814 100644
+--- a/src/tests/test_startup.py
++++ b/src/tests/test_startup.py
+@@ -42,5 +42,6 @@ def test_start_with_redis_down():
+             ],
+             env={
+                 "PRETIX_CONFIG_FILE": f.name,
++                "PYTHONPATH": os.environ.get("PYTHONPATH", ""),
+             }
+         ) == 0
