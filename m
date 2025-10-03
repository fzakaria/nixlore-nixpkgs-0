From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python313Packages.channels-redis: modernize
Date: Fri, 03 Oct 2025 07:57:57 +0000
Message-ID: <448168.patch.ba67692da30a@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/ba67692da30ae557774e20b598c0bd2c5a907736
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/channels-redis/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/channels-redis/default.nix b/pkgs/development/python-modules/channels-redis/default.nix
index f596113b56eb..242520999b35 100644
--- a/pkgs/development/python-modules/channels-redis/default.nix
+++ b/pkgs/development/python-modules/channels-redis/default.nix
@@ -6,9 +6,8 @@
   cryptography,
   fetchFromGitHub,
   msgpack,
-  pythonOlder,
-  redis,
   setuptools,
+  redis,
 }:
 
 buildPythonPackage rec {
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "4.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "django";
     repo = "channels_redis";
@@ -47,7 +44,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Redis-backed ASGI channel layer implementation";
     homepage = "https://github.com/django/channels_redis/";
-    changelog = "https://github.com/django/channels_redis/blob/${version}/CHANGELOG.txt";
+    changelog = "https://github.com/django/channels_redis/blob/${src.tag}/CHANGELOG.txt";
     license = licenses.bsd3;
     maintainers = with maintainers; [ mmai ];
   };
