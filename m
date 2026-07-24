From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "python3Packages.django-scheduler: 0.10.1 -> 1.0"
Date: Fri, 24 Jul 2026 04:51:36 +0000
Message-ID: <545121.patch.b37067cb6cd2@nixpkgs.nixlore.dev>
In-Reply-To: <545121@nixpkgs.nixlore.dev>
References: <545121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545121/commits/b37067cb6cd2b1e38e2d5d16ee10be6107245a35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e89a903bfe0bcc2e74092ee9a0c1704df96f83ad.

The 1.0 series is actually from 2009 and the 0.x series is much newer.
---
 .../python-modules/django-scheduler/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-scheduler/default.nix b/pkgs/development/python-modules/django-scheduler/default.nix
index e87268bdf2d7..b6808dfb43f8 100644
--- a/pkgs/development/python-modules/django-scheduler/default.nix
+++ b/pkgs/development/python-modules/django-scheduler/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "django-scheduler";
-  version = "1.0";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "llazzaro";
     repo = "django-scheduler";
-    tag = "v${version}";
-    hash = "sha256-TgIp2oqju3O6zPp3WMEB9HeNgAJILNkWWfbDFmMQ3eA=";
+    tag = version;
+    hash = "sha256-dY2TPo15RRWrv7LheUNJSQl4d/HeptSMM/wQirRSI5w=";
   };
 
   build-system = [ setuptools ];
@@ -64,7 +64,7 @@ buildPythonPackage rec {
   meta = {
     description = "Calendar app for Django";
     homepage = "https://github.com/llazzaro/django-scheduler";
-    changelog = "https://github.com/llazzaro/django-scheduler/releases/tag/${src.tag}";
+    changelog = "https://github.com/llazzaro/django-scheduler/releases/tag/${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ derdennisop ];
   };
