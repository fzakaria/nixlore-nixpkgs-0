From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mympd: use Lua 5.5
Date: Sat, 10 Oct 2026 14:23:16 +0000
Message-ID: <572508.patch.03dc359261ae@nixpkgs.nixlore.dev>
In-Reply-To: <572508@nixpkgs.nixlore.dev>
References: <572508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572508/commits/03dc359261ae148a34e553ba565fd4ca7fcc4e1c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the build-time bytecode compiler and embedded runtime together so
bundled libraries use the same Lua version as the interpreter.

Backport the accepted upstream dump callback fix with fetchpatch2 while
keeping myMPD pinned to release 26.0.0. Ignore Lua 5.5's empty final
dump-writer callback to avoid passing NULL to memcpy when caching script
bytecode. The fix was merged upstream in:
https://github.com/jcorporation/myMPD/commit/47e49136e413000035ab53b4201a287ba2e5f39b

Custom scripts that assign to for-loop variables or rely on __lt to
provide __le must be adapted. Scripts remain stored as source and are
compiled again after restart; the official myMPD-scripts collection
compiles unchanged. Interpreter overrides now use lua5_5 rather than
lua5_4.

Related to #570322.

Assisted-by: Codex (GPT-6.1-Sol)
---
 pkgs/by-name/my/mympd/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/mympd/package.nix b/pkgs/by-name/my/mympd/package.nix
index e9219647e5ed..d85d3d9e9cb3 100644
--- a/pkgs/by-name/my/mympd/package.nix
+++ b/pkgs/by-name/my/mympd/package.nix
@@ -2,11 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   pkg-config,
   libmpdclient,
   openssl,
-  lua5_4,
+  lua5_5,
   libid3tag,
   flac,
   pcre2,
@@ -27,13 +28,22 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-OwTYcyiRT/2K09UirhcNobXo1g9aDpz7eh5OYtA0eIo=";
   };
 
+  # Backport the Lua 5.5 dump fix until it is included in a release.
+  patches = [
+    (fetchpatch2 {
+      name = "mympd-lua55-dump-end.patch";
+      url = "https://github.com/jcorporation/myMPD/commit/47e49136e413000035ab53b4201a287ba2e5f39b.patch?full_index=1";
+      hash = "sha256-PLFvrGle7aa15FVju+Keo3sAeL5GAJ3SWqc4RKCwg6s=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
     gzip
     perl
     jq
-    lua5_4 # luac is needed for cross builds
+    lua5_5 # luac is needed for cross builds
   ];
   preConfigure = ''
     env MYMPD_BUILDDIR=$PWD/build ./build.sh createassets
@@ -41,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libmpdclient
     openssl
-    lua5_4
+    lua5_5
     libid3tag
     flac
     pcre2
