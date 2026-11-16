From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: 5.13.0 -> 5.14.2
Date: Mon, 16 Nov 2026 13:54:27 +0000
Message-ID: <589029.patch.e5490c47ef62@nixpkgs.nixlore.dev>
In-Reply-To: <589029@nixpkgs.nixlore.dev>
References: <589029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589029/commits/e5490c47ef6289df40100bf58388f5a0ce6fcf29
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65b2b996a3abb81fa1f37321ce255e02daca1406)
---
 .../ma/matomo/make-localhost-default-database-host.patch  | 8 +++-----
 pkgs/by-name/ma/matomo/package.nix                        | 4 ++--
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/make-localhost-default-database-host.patch b/pkgs/by-name/ma/matomo/make-localhost-default-database-host.patch
index a716586bcf4e..5484b61dd69d 100644
--- a/pkgs/by-name/ma/matomo/make-localhost-default-database-host.patch
+++ b/pkgs/by-name/ma/matomo/make-localhost-default-database-host.patch
@@ -1,13 +1,11 @@
-diff --git a/plugins/Installation/FormDatabaseSetup.php b/plugins/Installation/FormDatabaseSetup.php
-index 97c7e74460..d70e83d155 100644
 --- a/plugins/Installation/FormDatabaseSetup.php
 +++ b/plugins/Installation/FormDatabaseSetup.php
-@@ -96,7 +96,7 @@ class FormDatabaseSetup extends QuickForm2
- 
+@@ -91,7 +91,7 @@
+         $this->addElement('submit', 'submit', array('value' => Piwik::translate('General_Next') . ' »', 'class' => 'btn'));
  
          $defaults = array(
 -            'host'          => '127.0.0.1',
 +            'host'          => 'localhost',
-             'type'          => $defaultDatabaseType,
              'tables_prefix' => 'matomo_',
              'schema'        => 'Mysql',
+             'port'          => '3306',
diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index b3e374b3f23e..776e7fb05843 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
-  version = "5.13.0";
+  version = "5.14.2";
 
   src = fetchurl {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-KHf4zk2pPrjSAvEN9f0m3jmlekgc8KnZGvXY49vziPs=";
+    hash = "sha256-dpmCFjwWd8/SNJDyDa/7qm0NObMoRDmdv7rLokV/77c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
