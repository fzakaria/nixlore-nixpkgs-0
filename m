From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graphite-web: 1.1.10-unstable-2025-02-24 -> 1.1.10-unstable-2026-07-19, unbreak
Date: Sun, 11 Oct 2026 14:16:09 +0000
Message-ID: <572826.patch.2f201d33328a@nixpkgs.nixlore.dev>
In-Reply-To: <572826@nixpkgs.nixlore.dev>
References: <572826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572826/commits/2f201d33328ad0b1adb4290008d060137f6eedaf
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graphite-web/default.nix         | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index 1982c68d6739..3770ac500b43 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -13,6 +13,7 @@
   pyparsing,
   python-memcached,
   pytz,
+  setuptools,
   six,
   txamqp,
   urllib3,
@@ -31,16 +32,20 @@
 
 buildPythonPackage {
   pname = "graphite-web";
-  version = "1.1.10-unstable-2025-02-24";
+  version = "1.1.10-unstable-2026-07-19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "graphite-project";
     repo = "graphite-web";
-    rev = "49c28e2015d605ad9ec93524f7076dd924a4731a";
-    hash = "sha256-TxsQPhnI5WhQvKKkDEYZ8xnyg/qf+N9Icej6d6A0jC0=";
+    rev = "b23b548b24a2300f55d2fb676e37ed9f4bff9c31";
+    hash = "sha256-u73HCerkH3CayaxLZFkHWforQ3XjonGMzHsgzhhMqLw=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   postPatch = ''
     substituteInPlace webapp/graphite/settings.py \
       --replace-fail \
@@ -127,7 +132,5 @@ buildPythonPackage {
     maintainers = with lib.maintainers; [
       basvandijk
     ];
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
