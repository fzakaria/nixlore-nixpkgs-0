From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] savepagenow: 1.1.1 -> 1.3.0
Date: Fri, 25 Jul 2025 13:07:24 +0000
Message-ID: <428322.patch.874a0b473b0b@nixpkgs.nixlore.dev>
In-Reply-To: <428322@nixpkgs.nixlore.dev>
References: <428322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428322/commits/874a0b473b0b8258bd5e8feacf79686dd87b4fb9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/palewire/savepagenow/releases/tag/1.3.0
Changelog: https://github.com/palewire/savepagenow/releases/tag/1.2.3
Changelog: https://github.com/palewire/savepagenow/releases/tag/1.2.2
Changelog: https://github.com/palewire/savepagenow/releases/tag/1.2.1
Changelog: https://github.com/palewire/savepagenow/releases/tag/1.2.0
---
 pkgs/by-name/sa/savepagenow/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sa/savepagenow/package.nix b/pkgs/by-name/sa/savepagenow/package.nix
index 4be414d2f8c2..1dd2ad43edd9 100644
--- a/pkgs/by-name/sa/savepagenow/package.nix
+++ b/pkgs/by-name/sa/savepagenow/package.nix
@@ -6,17 +6,19 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "savepagenow";
-  version = "1.1.1";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pastpages";
     repo = "savepagenow";
-    rev = "v${version}";
-    sha256 = "1lz6rc47cds9rb35jdf8n13gr61wdkh5jqzx4skikm1yrqkwjyhm";
+    tag = version;
+    sha256 = "sha256-omQ28GqgBKC8W51c0qb6Tg06obXskyfF+2dg/13ah1M=";
   };
 
-  build-system = with python3Packages; [ setuptools ];
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  build-system = with python3Packages; [ setuptools-scm ];
 
   dependencies = with python3Packages; [
     click
