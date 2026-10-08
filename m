From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-health-check: 4.6.1 -> 4.8.0
Date: Thu, 08 Oct 2026 03:44:56 +0000
Message-ID: <571600.patch.ba2609d5617b@nixpkgs.nixlore.dev>
In-Reply-To: <571600@nixpkgs.nixlore.dev>
References: <571600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571600/commits/ba2609d5617b3a79d10985d159006c463269a867
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-health-check/default.nix        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
index 90b1fe80417a..921c5ba00c37 100644
--- a/pkgs/development/python-modules/django-health-check/default.nix
+++ b/pkgs/development/python-modules/django-health-check/default.nix
@@ -18,18 +18,20 @@
   aio-pika,
   httpx,
   feedparser,
+  fakeredis,
+  testcontainers,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "django-health-check";
-  version = "4.6.1";
+  version = "4.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codingjoe";
     repo = "django-health-check";
     tag = finalAttrs.version;
-    hash = "sha256-ZWYLbsFeDM219rUde12tp3bXKxQpb8VjyZ4iUAJM9X8=";
+    hash = "sha256-nz6ymaUz9FsNexFfMebVZ7+a1zExXCaDRC52Ly/OgP4=";
   };
 
   build-system = [
@@ -61,6 +63,8 @@ buildPythonPackage (finalAttrs: {
     psutil
     pytest-asyncio
     libredirect.hook
+    fakeredis
+    testcontainers
   ];
 
   disabledTests = [
