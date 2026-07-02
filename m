From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nanoboyadvance:_1.8.2_=E2=86=92_1.8.3-unstable-?= =?utf-8?q?2026-05-17?=
Date: Thu, 02 Jul 2026 19:13:31 +0000
Message-ID: <537471.c4869650936@nixpkgs.nixlore.dev>
In-Reply-To: <537471@nixpkgs.nixlore.dev>
References: <537471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537471#issuecomment-4869650936
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some change recommendations:
```patch
diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
index 15530f66d8da..f80413b876cc 100644
--- a/pkgs/by-name/na/nanoboyadvance/package.nix
+++ b/pkgs/by-name/na/nanoboyadvance/package.nix
@@ -7,8 +7,6 @@
   qt6,
   sdl3,
   fmt,
-  toml11,
-  libunarr,
 }:

 stdenv.mkDerivation (finalAttrs: {
@@ -42,8 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     sdl3
     fmt
-    toml11
-    libunarr
+    # Note: we could use the non-vendored unarr and toml11 libraries, however upstream has
+    # minor patches applied in their vendored third-party code, so let's just use them
   ];

   cmakeFlags = [
@@ -55,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];

   postPatch = ''
+    # don't install unarr library to the package output
+    substituteInPlace thirdparty/CMakeLists.txt \
+      --replace-fail 'add_subdirectory(unarr-1.1.1-patch)' 'add_subdirectory(unarr-1.1.1-patch EXCLUDE_FROM_ALL)'
+
     substituteInPlace thirdparty/unarr-1.1.1-patch/CMakeLists.txt \
       --replace-fail "-flto" ""
   '';
```

Since we're no longer actually using our own libunarr, we can remove it from the dependencies.
I also recommend removing toml11, as it's header only and very cheap to build, and upstream has some patches applied to it.

Also, currently, the vendored libunarr is being installed to the output of the package, so I added a patch that disables libunarr's install targets.
