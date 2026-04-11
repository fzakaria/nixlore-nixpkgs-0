From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] java-language-server: 0.2.46 -> 0.2.49
Date: Sat, 11 Apr 2026 14:59:20 +0000
Message-ID: <508992.patch.3c682cbc0d92@nixpkgs.nixlore.dev>
In-Reply-To: <508992@nixpkgs.nixlore.dev>
References: <508992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508992/commits/3c682cbc0d9236918435804ed5943be739b90b1c
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/georgewfraser/java-language-server/compare/d7f4303cd233cdad84daffbb871dd4512a2c8da2...58daaa29a0e2fe22764283607da6801cf8b493b9
---
 pkgs/by-name/ja/java-language-server/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ja/java-language-server/package.nix b/pkgs/by-name/ja/java-language-server/package.nix
index 7ab88894f51f..724c2ed0781c 100644
--- a/pkgs/by-name/ja/java-language-server/package.nix
+++ b/pkgs/by-name/ja/java-language-server/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  jdk_headless,
+  jdk25_headless,
   maven,
   makeWrapper,
 }:
@@ -20,22 +20,22 @@ let
 in
 maven.buildMavenPackage {
   pname = "java-language-server";
-  version = "0.2.46";
+  version = "0.2.49";
 
   src = fetchFromGitHub {
     owner = "georgewfraser";
     repo = "java-language-server";
     # commit hash is used as owner sometimes forgets to set tags. See https://github.com/georgewfraser/java-language-server/issues/104
-    rev = "d7f4303cd233cdad84daffbb871dd4512a2c8da2";
-    sha256 = "sha256-BIcfwz+pLQarnK8XBPwDN2nrdvK8xqUo0XFXk8ZV/h0=";
+    rev = "58daaa29a0e2fe22764283607da6801cf8b493b9";
+    hash = "sha256-rHtnsZxcZKq1IGZJXE8nkv2iyS09kuNlqaVsRWpMwjM=";
   };
 
   mvnFetchExtraArgs.dontConfigure = true;
-  mvnJdk = jdk_headless;
-  mvnHash = "sha256-xxTR+2E+4nIkGwxCk0B+f0//rLdlqO/nwRaArxt3u8U=";
+  mvnJdk = jdk25_headless;
+  mvnHash = "sha256-mSjz5OM/tMZuiX4kmB1DprvQuIP4EzeDpAr4oQ5T11s=";
 
   nativeBuildInputs = [
-    jdk_headless
+    jdk25_headless
     makeWrapper
   ];
 
