From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ios-safari-remote-debug: fix version, modernize
Date: Tue, 08 Sep 2026 01:48:48 +0000
Message-ID: <561122.patch.0c55eac978b7@nixpkgs.nixlore.dev>
In-Reply-To: <561122@nixpkgs.nixlore.dev>
References: <561122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561122/commits/0c55eac978b74db0769a08703d9a1930756e2802
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/io/ios-safari-remote-debug/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/io/ios-safari-remote-debug/package.nix b/pkgs/by-name/io/ios-safari-remote-debug/package.nix
index 0986c2f83f43..3ed226527189 100644
--- a/pkgs/by-name/io/ios-safari-remote-debug/package.nix
+++ b/pkgs/by-name/io/ios-safari-remote-debug/package.nix
@@ -4,9 +4,11 @@
   fetchgit,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "ios-safari-remote-debug";
-  version = "unstable-2024-09-09";
+  version = "0-unstable-2024-09-09";
+
+  __structuredAttrs = true;
 
   src = fetchgit {
     url = "https://git.gay/besties/ios-safari-remote-debug.git";
@@ -19,12 +21,12 @@ buildGoModule rec {
 
   postPatch = ''
     substituteInPlace build/build.go \
-      --replace-fail 'cp.Copy("' 'cp.Copy("${placeholder "out"}/share/${pname}/'
+      --replace-fail 'cp.Copy("' 'cp.Copy("${placeholder "out"}/share/${finalAttrs.pname}/'
   '';
 
   postBuild = ''
-    mkdir -p $out/share/${pname}
-    cp -r injectedCode views $out/share/${pname}
+    mkdir -p $out/share/${finalAttrs.pname}
+    cp -r injectedCode views $out/share/${finalAttrs.pname}
   '';
 
   meta = {
@@ -34,4 +36,4 @@ buildGoModule rec {
     mainProgram = "ios-safari-remote-debug";
     maintainers = [ ];
   };
-}
+})
