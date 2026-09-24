From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] expat: make version easily overridable
Date: Thu, 24 Sep 2026 14:40:52 +0000
Message-ID: <566531.patch.cf4cb44ce0ad@nixpkgs.nixlore.dev>
In-Reply-To: <566531@nixpkgs.nixlore.dev>
References: <566531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566531/commits/cf4cb44ce0ad1396d7026e35a42652e07e73bae5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, doing e.g.

```
expat.overrideAttrs (old: {
  version = "2.8.1";
  src = old.src.overrideAttrs { hash = ""; };
})
```

would not work since `tag` was created outside `mkDerivation` using
`version`, not `finalAttrs.version`. Most sensible perhaps would be to
move it inside (e.g. `mkDerivation (finalAttrs: let tag = … in …`),
however then `nix fmt` wants to indent everything. So instead keep it
outside but make it a fn that takes the version, and always use
`finalAttrs.version`.

(cherry picked from commit 5c8bac0971dd2895c0989b3b8c3392e812b54e39)
---
 pkgs/by-name/ex/expat/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ex/expat/package.nix b/pkgs/by-name/ex/expat/package.nix
index 44df814f0746..ed2fdf1a711e 100644
--- a/pkgs/by-name/ex/expat/package.nix
+++ b/pkgs/by-name/ex/expat/package.nix
@@ -18,17 +18,17 @@
 # files.
 
 let
-  version = "2.8.4";
-  tag = "R_${lib.replaceStrings [ "." ] [ "_" ] version}";
+  tagFor = version: "R_${lib.replaceStrings [ "." ] [ "_" ] version}";
 in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "expat";
-  inherit version;
+  version = "2.8.4";
 
   src = fetchurl {
     url =
       with finalAttrs;
-      "https://github.com/libexpat/libexpat/releases/download/${tag}/${pname}-${version}.tar.xz";
+      "https://github.com/libexpat/libexpat/releases/download/${tagFor version}/${pname}-${version}.tar.xz";
     hash = "sha256-ZWrhzI2jtOpRO7TiVPM+YkOTgITA7GI52oczdrCZhac=";
   };
 
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/libexpat/libexpat/blob/${tag}/expat/Changes";
+    changelog = "https://github.com/libexpat/libexpat/blob/${tagFor finalAttrs.version}/expat/Changes";
     homepage = "https://libexpat.github.io/";
     description = "Stream-oriented XML parser library written in C";
     mainProgram = "xmlwf";
