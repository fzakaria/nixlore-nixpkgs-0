From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] lasuite-meet: 1.11.0 -> 1.12.0
Date: Thu, 30 Apr 2026 16:46:34 +0000
Message-ID: <515105.patch.ce8ef04eb1ef@nixpkgs.nixlore.dev>
In-Reply-To: <515105@nixpkgs.nixlore.dev>
References: <515105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515105/commits/ce8ef04eb1efb1efc6e147a0284bd24294afaf76
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/suitenumerique/meet/compare/v1.11.0...v1.12.0

Changelog: https://github.com/suitenumerique/meet/blob/v1.12.0/CHANGELOG.md
---
 pkgs/by-name/la/lasuite-meet/gh1199.patch | 32 -----------------------
 pkgs/by-name/la/lasuite-meet/package.nix  |  8 ++----
 2 files changed, 2 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/la/lasuite-meet/gh1199.patch

diff --git a/pkgs/by-name/la/lasuite-meet/gh1199.patch b/pkgs/by-name/la/lasuite-meet/gh1199.patch
deleted file mode 100644
index 8545a1f6d108..000000000000
--- a/pkgs/by-name/la/lasuite-meet/gh1199.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From cacd75fc0aeba7cf1733193c28c6118e2c249999 Mon Sep 17 00:00:00 2001
-From: Martin Weinelt <hexa@darmstadt.ccc.de>
-Date: Tue, 24 Mar 2026 16:07:00 +0100
-Subject: [PATCH] =?UTF-8?q?=F0=9F=90=9B(backend):=20fix=20module=20inclusi?=
- =?UTF-8?q?on=20with=20uv-build?=
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-After migrating to uv-build only the module matching the project name was
-included in sdist/wheel packages. Without a src layout additional modules
-need to be tracked manually to ship them in built packages.
----
- pyproject.toml | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/pyproject.toml b/pyproject.toml
-index 1f7757146..4a04e995d 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -90,6 +90,11 @@ dev = [
- ]
-
- [tool.uv.build-backend]
-+module-name = [
-+    "core",
-+    "demo",
-+    "meet"
-+]
- module-root = ""
- source-exclude = [
-     "**/tests/**",
diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index 0228d0eab0d5..338d8094a6c8 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -13,14 +13,14 @@ in
 
 python.pkgs.buildPythonApplication rec {
   pname = "lasuite-meet";
-  version = "1.11.0";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "meet";
     tag = "v${version}";
-    hash = "sha256-CvpGDfdK1+EJ+Tj9NLrfRfK4VpJVcDqezVJL6ZVdOQ8=";
+    hash = "sha256-xm9NhsoM4ggLdtULfiUqJkB41n8q6eS8g4Q/zBaKRbs=";
   };
 
   sourceRoot = "source/src/backend";
@@ -28,10 +28,6 @@ python.pkgs.buildPythonApplication rec {
   patches = [
     # Support configuration throught environment variables for SECURE_*
     ./secure_settings.patch
-    # Fix module inclusion after switching to uv-build
-    # https://github.com/suitenumerique/meet/pull/1199
-    ./gh1199.patch
-
   ];
 
   postPatch = ''
