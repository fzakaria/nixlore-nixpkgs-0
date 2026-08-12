From: "Jake Leahy" <jake@leahy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-atlas: unstable-2023-09-22 -> 0.14.12
Date: Wed, 12 Aug 2026 11:08:46 +0000
Message-ID: <551824.patch.b16c8c213f76@nixpkgs.nixlore.dev>
In-Reply-To: <551824@nixpkgs.nixlore.dev>
References: <551824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551824/commits/b16c8c213f769b8e927beba126bae633ff256a73
X-GitHub-Login: ire4ever1190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps to latest sources and adds in the single dependency it needs. The JSON lock file was working and atlas was expecting the dep in a certain folder so was easier to just clone

Don't need to delete the config.nims anymore + it contains needed defines like SSL and atomicArc
---
 pkgs/by-name/ni/nim-atlas/package.nix | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nim-atlas/package.nix b/pkgs/by-name/ni/nim-atlas/package.nix
index bc35b46ba46d..45fc0714523a 100644
--- a/pkgs/by-name/ni/nim-atlas/package.nix
+++ b/pkgs/by-name/ni/nim-atlas/package.nix
@@ -5,20 +5,33 @@
   openssl,
 }:
 
+let
+  # Atlas needs the dep in a certain place, easier to download and and place in deps/ folder
+  sat = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "sat";
+    # The atlas nimble file (https://github.com/nim-lang/atlas/blob/master/atlas.nimble) doesn't
+    # provide a version and upstream sat package has no version tags. This is the latest commit
+    # as of 2026-08-14
+    rev = "9d52513b3c68bfb929dbd687d4fb2836cfee6936";
+    hash = "sha256-y9kFjYFrmVejIE8fSh4AehaNnCO/UISssrnGwwcnJLk=";
+  };
+in
 buildNimPackage (
-  final: prev: {
+  final: prev: rec {
     pname = "atlas";
-    version = "unstable-2023-09-22";
+    version = "0.14.12";
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "atlas";
-      rev = "ab22f997c22a644924c1a9b920f8ce207da9b77f";
-      hash = "sha256-TsZ8TriVuKEY9/mV6KR89eFOgYrgTqXmyv/vKu362GU=";
+      rev = "${version}";
+      hash = "sha256-7LPjxqsWlZ0tjsXfMF0q93O9VLDgT+7J20QrJ+1ihDg=";
     };
     buildInputs = [ openssl ];
-    prePatch = ''
-      rm config.nims
-    ''; # never trust a .nims file
+    preConfigure = ''
+      mkdir deps
+      cp -r ${sat} deps/sat
+    '';
     doCheck = false; # tests will clone repos
     meta = final.src.meta // {
       description = "Nim package cloner";
