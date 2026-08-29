From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kivy: fix builds on `aarch64-darwin`
Date: Sat, 29 Aug 2026 20:41:53 +0000
Message-ID: <557801.c5464773664@nixpkgs.nixlore.dev>
In-Reply-To: <557801@nixpkgs.nixlore.dev>
References: <557801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557801#issuecomment-5464773664
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kivy now enables ANGLE by default on Darwin, so just add the ANGLE dependency and configure its include and library paths

it builds just fine, dunno how to test it though

```diff
diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index ddf14b3be159..a974a21f7d86 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -15,6 +15,7 @@
   SDL2_image,
   SDL2_ttf,
   SDL2_mixer,
+  angle,
   withGstreamer ? true,
   gst_all_1,
   pygments,
@@ -66,6 +67,9 @@ buildPythonPackage (finalAttrs: {
     libx11
     mtdev
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    angle
+  ]
   ++ lib.optionals withGstreamer (
     with gst_all_1;
     [
@@ -102,6 +106,10 @@ buildPythonPackage (finalAttrs: {
         "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
       ]
     );
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    KIVY_ANGLE_INCLUDE_DIR = "${lib.getInclude angle}/include";
+    KIVY_ANGLE_LIB_DIR = "${lib.getLib angle}/lib";
   };
 
   /*
```
