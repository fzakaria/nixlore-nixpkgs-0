From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Sat, 20 Jun 2026 13:40:01 +0000
Message-ID: <514056.rc3446488579@nixpkgs.nixlore.dev>
In-Reply-To: <514056.r4537450895@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.r4537450895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3446488579
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -135,7 +135,7 @@ assert lib.assertMsg (invalidPlugins == [ ])
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gst-plugins-rs";
> -  version = "0.14.4";
> +  version = "0.15.2";

**[blocking]** This one fails:
```
gst-plugins-rs> The Meson build system
gst-plugins-rs> Version: 1.10.2
gst-plugins-rs> Source dir: /build/source
gst-plugins-rs> Build dir: /build/source/build
gst-plugins-rs> Build type: native build
gst-plugins-rs>
gst-plugins-rs> meson.build:1:0: ERROR: Unknown option: "fmp4".
gst-plugins-rs>
gst-plugins-rs> A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
Fixing that there is a few other errors.

Here is a patch to make it work (though please double check it is actually correct to just remove mp4/fmp4):
```diff
diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index 54f40cfd20bd..e470e01a1dfc 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -13,6 +13,7 @@
   lld,
   nasm,
   cmake,
+  libGL,
   gstreamer,
   gst-plugins-base,
   gst-plugins-bad,
@@ -52,8 +53,6 @@ let
 
     # mux
     flavors = [ ];
-    fmp4 = [ ];
-    mp4 = [ ];
 
     # net
     aws = [ openssl ];
@@ -142,6 +141,11 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  postPatch = ''
+    patchShebangs \
+      cargo_wrapper.py
+  '';
+
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "gstreamer";
@@ -189,6 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gstreamer
     gst-plugins-base
+    libGL
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_gstreamer
```

And even then some fail due to tests:
```
gst-plugins-rs> Summary of Failures:
gst-plugins-rs>
gst-plugins-rs>  7/36 gst-plugins-rs:threadshare    FAIL           446.44s   exit status 1
gst-plugins-rs>  9/36 gst-plugins-rs:hlssink3       FAIL           609.51s   exit status 1
gst-plugins-rs> 16/36 gst-plugins-rs:webrtc         FAIL           1307.70s   exit status 1
gst-plugins-rs> 23/36 gst-plugins-rs:tracers        FAIL           1662.95s   exit status 1
gst-plugins-rs>
gst-plugins-rs> Ok:                32
gst-plugins-rs> Fail:              4
```

Not sure what might be missing here.
