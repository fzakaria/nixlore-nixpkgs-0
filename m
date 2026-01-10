From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Sat, 10 Jan 2026 10:26:40 +0000
Message-ID: <478194.c3732353451@nixpkgs.nixlore.dev>
In-Reply-To: <478194@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#issuecomment-3732353451
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really baffled by the hash issue [...] I _think_ something's wrong on your end because I also see that the last of your patches has the same hash for the main source and the drivedb source, which shouldn't be the case.

Yep, I think this was me distracted or rushing. Tried again just now and the update script seems to work correctly:

### Revert to 7.2
```patch
diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index 40f81b5413db..77f4731257e0 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartmontools";
-  version = "7.5";
+  version = "7.2";
 
   src = fetchFromGitHub {
     owner = "smartmontools";
     repo = "smartmontools";
     tag = "RELEASE_${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-/2J73F97yiPlUnGkzewWzU+sARaeqgVc/3ScjVlHhQE=";
+    hash = "sha256-8vqBbQHpvTx6Zo+fyYqJDbmv+FL/VWu18WBSozfdLOk=";
   };
 
   prePatch = ''
@@ -57,8 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
   drivedb = fetchFromGitHub {
     owner = "smartmontools";
     repo = "smartmontools";
-    rev = "794fa5069ee298c82f93ff0a7f7ef6a5fdd10e5e";
-    hash = "sha256-WBed5elI+WsIiIJ1YVkdVGJ4XMrGRFIFWqk6ffVl0bU=";
+    rev = "b1ed1008a8c2dc8a0c3db7be9ec5081199f2e5f9";
+    hash = "sha256-FeeAYqy6vIpnfRxDbXhHylZYHVik8B8jbxP+gDfweuY=";
     postFetch = ''
       mv "$out/smartmontools/drivedb.h" "$TMPDIR/drivedb.h"
       rm -rf "$out"
-- 
2.52.0
```

### Run update script
```patch
diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index 77f4731257e0..40f81b5413db 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartmontools";
-  version = "7.2";
+  version = "7.5";
 
   src = fetchFromGitHub {
     owner = "smartmontools";
     repo = "smartmontools";
     tag = "RELEASE_${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-8vqBbQHpvTx6Zo+fyYqJDbmv+FL/VWu18WBSozfdLOk=";
+    hash = "sha256-/2J73F97yiPlUnGkzewWzU+sARaeqgVc/3ScjVlHhQE=";
   };
 
   prePatch = ''
@@ -57,8 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
   drivedb = fetchFromGitHub {
     owner = "smartmontools";
     repo = "smartmontools";
-    rev = "b1ed1008a8c2dc8a0c3db7be9ec5081199f2e5f9";
-    hash = "sha256-FeeAYqy6vIpnfRxDbXhHylZYHVik8B8jbxP+gDfweuY=";
+    rev = "794fa5069ee298c82f93ff0a7f7ef6a5fdd10e5e";
+    hash = "sha256-WBed5elI+WsIiIJ1YVkdVGJ4XMrGRFIFWqk6ffVl0bU=";
     postFetch = ''
       mv "$out/smartmontools/drivedb.h" "$TMPDIR/drivedb.h"
       rm -rf "$out"
-- 
2.52.0
```
