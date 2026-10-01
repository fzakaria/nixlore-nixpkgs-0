From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerdns-admin: Fix build by upgrading yarn lock
Date: Thu, 01 Oct 2026 07:20:23 +0000
Message-ID: <568914.patch.56b93fbed9a3@nixpkgs.nixlore.dev>
In-Reply-To: <568914@nixpkgs.nixlore.dev>
References: <568914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568914/commits/56b93fbed9a3d178e7a2a561c7705ef412c961c1
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it fails due to lock version 10 being expected.
---
 pkgs/by-name/po/powerdns-admin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/powerdns-admin/package.nix b/pkgs/by-name/po/powerdns-admin/package.nix
index 7aafa5bb862a..88b025b4f043 100644
--- a/pkgs/by-name/po/powerdns-admin/package.nix
+++ b/pkgs/by-name/po/powerdns-admin/package.nix
@@ -21,8 +21,8 @@ let
 
   inherit (yarn-berry_4-fetcher) fetchYarnBerryDeps yarnBerryConfigHook;
 
-  yarnLock = runCommand "yarn-v9.lock" { } ''
-    sed -e 's/^  version: 8$/  version: 9/' ${src}/yarn.lock > $out
+  yarnLock = runCommand "yarn-v10.lock" { } ''
+    sed -e 's/^  version: 8$/  version: 10/' ${src}/yarn.lock > $out
   '';
 
   python = python3;
@@ -76,7 +76,7 @@ let
 
     offlineCache = fetchYarnBerryDeps {
       inherit yarnLock;
-      hash = "sha256-VVew6/rjc0Uz6xM2komL9Sceym3vFrGnAqrdLtGxQVI=";
+      hash = "sha256-jdYmtAbEhZwaNGmUVTyvz4ejhTRJg95fsy+7r8dwWS8=";
     };
 
     postPatch = ''
