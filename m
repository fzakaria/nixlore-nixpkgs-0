From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfixadmin: 4.0.1 -> 4.0.5
Date: Fri, 06 Nov 2026 16:02:19 +0000
Message-ID: <584073.patch.17156690204b@nixpkgs.nixlore.dev>
In-Reply-To: <584073@nixpkgs.nixlore.dev>
References: <584073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584073/commits/17156690204bd7f7057312aa817a481e8bd05af0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #583077

(cherry picked from commit adf6347d6da4dc1564f5eb1b25b756268a3e8363)
---
 pkgs/by-name/po/postfixadmin/composer.lock | 6 ++----
 pkgs/by-name/po/postfixadmin/package.nix   | 6 +++---
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/po/postfixadmin/composer.lock b/pkgs/by-name/po/postfixadmin/composer.lock
index c4ffd31dff9c..870de3b63a42 100644
--- a/pkgs/by-name/po/postfixadmin/composer.lock
+++ b/pkgs/by-name/po/postfixadmin/composer.lock
@@ -4,7 +4,7 @@
         "Read more about it at https://getcomposer.org/doc/01-basic-usage.md#installing-dependencies",
         "This file is @generated automatically"
     ],
-    "content-hash": "eb92e08e356e7bf8277eacd8402a3097",
+    "content-hash": "6ec0ec637cd8768e7d99e31b1c3b5e04",
     "packages": [
         {
             "name": "bacon/bacon-qr-code",
@@ -6055,9 +6055,7 @@
         "php": ">=7.4"
     },
     "platform-dev": {
-        "ext-mysqli": "*",
-        "ext-sqlite3": "*",
         "ext-mbstring": "*"
     },
-    "plugin-api-version": "2.6.0"
+    "plugin-api-version": "2.9.0"
 }
diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
index baea81c99de4..624f956d6ba7 100644
--- a/pkgs/by-name/po/postfixadmin/package.nix
+++ b/pkgs/by-name/po/postfixadmin/package.nix
@@ -9,19 +9,19 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "postfixadmin";
-  version = "4.0.1";
+  version = "4.0.5";
 
   src = fetchFromGitHub {
     owner = "postfixadmin";
     repo = "postfixadmin";
     tag = "postfixadmin-${finalAttrs.version}";
-    hash = "sha256-mr5FBURTGP2J3JMlcexXjz4GFJNqPR4rZyqHVN7+6iM=";
+    hash = "sha256-56lLWeVwEK/phn+AEfrdZAwisp9/9hrNSkcvHacooc4=";
   };
 
   # Upstream does not ship a lock file, we have to maintain our own for now.
   # https://github.com/postfixadmin/postfixadmin/issues/948
   composerLock = ./composer.lock;
-  vendorHash = "sha256-uyHEfWCC6V4d+ez7FbqBKrh4IfbQ2pgD4UvbdGEfobI=";
+  vendorHash = "sha256-wlrkO+OIrcn/yS3/1cecz/aJLLsBcMOSkp6+blNLDeI=";
 
   postInstall = ''
     out_dir="$out"/share/php/postfixadmin/
