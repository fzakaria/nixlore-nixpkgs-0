From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.licenses: replace qwt with qwtException
Date: Mon, 01 Sep 2025 19:50:07 +0000
Message-ID: <439307.patch.33f92fb5652c@nixpkgs.nixlore.dev>
In-Reply-To: <439307@nixpkgs.nixlore.dev>
References: <439307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439307/commits/33f92fb5652cee673eed10c102c62216d5d26d37
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                           | 6 +++---
 pkgs/development/libraries/qwt/6_1.nix     | 5 ++++-
 pkgs/development/libraries/qwt/default.nix | 5 ++++-
 3 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 103e52666bfe..8be291e5bab4 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1170,9 +1170,9 @@ lib.mapAttrs mkLicense (
       fullName = "Q Public License 1.0";
     };
 
-    qwt = {
-      fullName = "Qwt License, Version 1.0";
-      url = "https://qwt.sourceforge.io/qwtlicense.html";
+    qwtException = {
+      spdxId = "Qwt-exception-1.0";
+      fullName = "Qwt exception 1.0";
     };
 
     ruby = {
diff --git a/pkgs/development/libraries/qwt/6_1.nix b/pkgs/development/libraries/qwt/6_1.nix
index bf5a4c35a702..e5c5196cbb73 100644
--- a/pkgs/development/libraries/qwt/6_1.nix
+++ b/pkgs/development/libraries/qwt/6_1.nix
@@ -36,7 +36,10 @@ stdenv.mkDerivation rec {
     description = "Qt widgets for technical applications";
     homepage = "http://qwt.sourceforge.net/";
     # LGPL 2.1 plus a few exceptions (more liberal)
-    license = licenses.qwt;
+    license = with lib.licenses; [
+      lgpl21Only
+      qwtException
+    ];
     platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
   };
diff --git a/pkgs/development/libraries/qwt/default.nix b/pkgs/development/libraries/qwt/default.nix
index 7ff4c929e486..36c82a030550 100644
--- a/pkgs/development/libraries/qwt/default.nix
+++ b/pkgs/development/libraries/qwt/default.nix
@@ -42,7 +42,10 @@ stdenv.mkDerivation rec {
     description = "Qt widgets for technical applications";
     homepage = "http://qwt.sourceforge.net/";
     # LGPL 2.1 plus a few exceptions (more liberal)
-    license = lib.licenses.qwt;
+    license = with lib.licenses; [
+      lgpl21Only
+      qwtException
+    ];
     platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
   };
