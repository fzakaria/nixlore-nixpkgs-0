From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liv.trivial.version: don't make it available as lib.version
Date: Sat, 13 Jul 2019 07:40:46 +0000
Message-ID: <64693.patch.710ee5f2427b@nixpkgs.nixlore.dev>
In-Reply-To: <64693@nixpkgs.nixlore.dev>
References: <64693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64693/commits/710ee5f2427bbd9654ec8fdad72e56e24918878f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because it's not uncommon that it gets accidentally used.
---
 doc/doc-support/default.nix | 2 +-
 lib/default.nix             | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index 53990b677196..68842e8e4543 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -2,7 +2,7 @@
 let
   locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs; };
   functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs; };
-  version = pkgs.lib.version;
+  version = pkgs.lib.nixpkgsVersion;
 
   epub-xsl = pkgs.writeText "epub.xsl" ''
     <?xml version='1.0'?>
diff --git a/lib/default.nix b/lib/default.nix
index 3efaaf0f8f9e..d860f5f78018 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -59,7 +59,7 @@ let
       stringLength sub substring tail;
     inherit (trivial) id const concat or and bitAnd bitOr bitXor bitNot
       boolToString mergeAttrs flip mapNullable inNixShell min max
-      importJSON warn info showWarnings nixpkgsVersion version mod compare
+      importJSON warn info showWarnings nixpkgsVersion mod compare
       splitByAndCompare functionArgs setFunctionArgs isFunction;
     inherit (fixedPoints) fix fix' converge extends composeExtensions
       makeExtensible makeExtensibleWithCustomName;
