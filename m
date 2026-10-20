From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Tue, 20 Oct 2026 08:45:39 +0000
Message-ID: <531687.c6287097578@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#issuecomment-6287097578
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads-up @MidAutumnMoon. I've rebased this PR onto master. Upstream hasn't created a tag for the release (yet?), so I pinned the source to the commit.

I also combined the vendor derivations for `mozc`, `ibus-mozc`, and `emacs-mozc` in the first commit. Their lockfiles and common vendor contents were almost identical, so this seemed like a better implementation.

Diff against the previous version
`pkgs/by-name/em/emacs-mozc/package.nix`
```diff
diff --git a/pkgs/by-name/em/emacs-mozc/package.nix b/pkgs/by-name/em/emacs-mozc/package.nix
index bf39c31c7c0f..bef24fc64fdc 100644
--- a/pkgs/by-name/em/emacs-mozc/package.nix
+++ b/pkgs/by-name/em/emacs-mozc/package.nix
@@ -15,7 +15,7 @@ let
     src
     bazel
     bazelCommonArgs
-    mkVendorDeps
+    vendorDeps
     setupBazelVendor
     ;
   pname = "emacs-mozc";
@@ -42,18 +42,6 @@ let
     "--action_env=LIBRARY_PATH=${libraryPath}"
     "unix/emacs:mozc_emacs_helper"
   ];
-
-  vendorDeps = mkVendorDeps {
-    inherit
-      pname
-      src
-      version
-      nativeBuildInputs
-      buildInputs
-      bazelArgs
-      ;
-    hash = "sha256-WR2e1lYVwqwplBm6z39P0WaaIUzuY/9fcTMOw8BzL7o=";
-  };
 in
 stdenv.mkDerivation {
   inherit
```
`pkgs/by-name/fc/fcitx5-mozc/package.nix`
```diff
diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index 995118fbd69d..cac98549bdb5 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -20,14 +20,14 @@ let
   bazel = bazel_9;
 
   pname = "fcitx5-mozc";
-  version = "3.34.6239";
+  version = "3.35.6354";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "mozc";
     fetchSubmodules = true;
-    rev = "35898ee6c4f7424ae73000bbd754510d7ab772d0";
-    hash = "sha256-PQtHjZAwo/hImF+7nVEEs85uZbwO1zaXVy+/qbhMY9Q=";
+    rev = "a74b67127d710da4dc6fdbbd17320d04741174de";
+    hash = "sha256-ITFhc3IetbFWThMoidIDvMWl2gCxiWVyVwxbLCQBSDI=";
   };
 
   nativeBuildInputs = [
@@ -66,7 +66,7 @@ let
       buildInputs
       bazelArgs
       ;
-    hash = "sha256-Qbm923murIovTk0BZoEENLWT/OV2rGCI6haEhf08W0M=";
+    hash = "sha256-1Z5lNVNgXRagNCIrTclnXILk/x554/xTZ/AAadNBKJI=";
   };
 in
 stdenv.mkDerivation {
```
`pkgs/by-name/ib/ibus-mozc/package.nix`
```diff
diff --git a/pkgs/by-name/ib/ibus-mozc/package.nix b/pkgs/by-name/ib/ibus-mozc/package.nix
index ed2d08150fbb..67d1d451aada 100644
--- a/pkgs/by-name/ib/ibus-mozc/package.nix
+++ b/pkgs/by-name/ib/ibus-mozc/package.nix
@@ -22,7 +22,7 @@ let
     src
     bazel
     bazelCommonArgs
-    mkVendorDeps
+    vendorDeps
     setupBazelVendor
     ;
 
@@ -55,18 +55,6 @@ let
     "renderer/qt:mozc_renderer"
     "unix/ibus:ibus_mozc"
   ];
-
-  vendorDeps = mkVendorDeps {
-    inherit
-      pname
-      src
-      version
-      nativeBuildInputs
-      buildInputs
-      bazelArgs
-      ;
-    hash = "sha256-Qbm923murIovTk0BZoEENLWT/OV2rGCI6haEhf08W0M=";
-  };
 in
 stdenv.mkDerivation {
   inherit
```
`pkgs/by-name/ib/ibus-mozc/renderer-path.patch`
```diff
diff --git a/pkgs/by-name/ib/ibus-mozc/renderer-path.patch b/pkgs/by-name/ib/ibus-mozc/renderer-path.patch
index 9e0d1c0e674f..5159ecf319de 100644
--- a/pkgs/by-name/ib/ibus-mozc/renderer-path.patch
+++ b/pkgs/by-name/ib/ibus-mozc/renderer-path.patch
@@ -1,6 +1,6 @@
 --- a/src/base/system_util.cc
 +++ b/src/base/system_util.cc
-@@ -538,7 +538,7 @@ std::string SystemUtil::GetRendererPath() {
+@@ -356,7 +356,7 @@ std::string SystemUtil::GetRendererPath() {
    if (server_path.empty()) {
      return "";
    }
```
`pkgs/by-name/mo/mozc/package.nix`
```diff
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index 770b8880a43a..ec4c659526de 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -4,6 +4,8 @@
   qt6,
   pkg-config,
   bazel_9,
+  glib,
+  ibus,
   xdg-utils,
   python3,
   libglvnd,
@@ -21,13 +23,13 @@ let
   ut-dictionary = merge-ut-dictionaries.override { inherit dictionaries; };
 
   pname = "mozc-server";
-  version = "3.34.6239";
+  version = "3.35.6354";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "mozc";
-    tag = version;
-    hash = "sha256-m7hxJafQVXIaV3l6s5Xix8liXf4NN18Jwv0CzTrdYqM=";
+    rev = "0136c35782536cb43d710575c311cd4185982738";
+    hash = "sha256-T7+DhHAH07ZY/AzQkth75A+Gy5oarMHKtG3l3XPYu6s=";
     fetchSubmodules = true;
   };
 
@@ -163,16 +165,28 @@ let
     done > vendor_dir/VENDOR.bazel
   '';
 
+  # Vendor dependencies are shared by `mozc-server`, `ibus-mozc` and
+  # `emacs-mozc`.  These packages use the same upstream source and
+  # lockfile, so this vendors a superset of their dependencies. The
+  # `ibus` and `glib` dependencies are only used while fetching the
+  # vendor sources and will not appear in the output.
   vendorDeps = mkVendorDeps {
     inherit
       pname
       src
       version
       nativeBuildInputs
-      buildInputs
-      bazelArgs
       ;
-    hash = "sha256-lphaGnHOPFHAZDyrIH0gzBom7FQwI/Tai0bMRI6UbB8=";
+    buildInputs = buildInputs ++ [
+      glib
+      ibus
+    ];
+    bazelArgs = bazelArgs ++ [
+      "renderer/qt:mozc_renderer"
+      "unix/ibus:ibus_mozc"
+      "unix/emacs:mozc_emacs_helper"
+    ];
+    hash = "sha256-7qZhXZWxHqAxf6iv7yTX5m1Yjv4B5t4k7dxVJxl/5Q4=";
   };
 in
 stdenv.mkDerivation {
```
