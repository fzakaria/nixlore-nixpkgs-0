From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigfetch: 0.30.0 -> 0.32.0
Date: Mon, 30 Nov 2026 03:40:13 +0000
Message-ID: <595353.patch.9a01cd94fa8b@nixpkgs.nixlore.dev>
In-Reply-To: <595353@nixpkgs.nixlore.dev>
References: <595353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595353/commits/9a01cd94fa8bf11bc260dcb7a14a7e069bcee1ae
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/zi/zigfetch/darwin.patch | 11 +++++------
 pkgs/by-name/zi/zigfetch/package.nix  | 22 +++++++++++++++++-----
 2 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/zi/zigfetch/darwin.patch b/pkgs/by-name/zi/zigfetch/darwin.patch
index 7eb07878f074..ddd93587f3af 100644
--- a/pkgs/by-name/zi/zigfetch/darwin.patch
+++ b/pkgs/by-name/zi/zigfetch/darwin.patch
@@ -1,14 +1,13 @@
 diff --git a/build.zig b/build.zig
-index 8093504..5ab12ca 100644
 --- a/build.zig
 +++ b/build.zig
-@@ -27,6 +27,9 @@ pub fn build(b: *std.Build) void {
-     if (target.result.os.tag == .macos) {
-         exe.linkFramework("CoreFoundation");
-         exe.linkFramework("IOKit");
+@@ -80,6 +80,9 @@
+     if (is_macos) {
+         exe.root_module.linkFramework("CoreFoundation", .{ .needed = true });
+         exe.root_module.linkFramework("IOKit", .{ .needed = true });
 +        exe.root_module.addFrameworkPath(.{
 +            .cwd_relative = "@darwin-frameworks@",
 +        });
      }
  
-     if (target.result.os.tag == .linux) {
+     // This declares intent for the executable to be installed into the
diff --git a/pkgs/by-name/zi/zigfetch/package.nix b/pkgs/by-name/zi/zigfetch/package.nix
index 2bac951b5fbf..cbb5a90e6ab9 100644
--- a/pkgs/by-name/zi/zigfetch/package.nix
+++ b/pkgs/by-name/zi/zigfetch/package.nix
@@ -2,24 +2,36 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig_0_16,
+  zig_0_17,
   pciutils,
   apple-sdk,
   replaceVars,
 }:
 
+let
+  zig = zig_0_17;
+in
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "zigfetch";
-  version = "0.30.0";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "utox39";
     repo = "zigfetch";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oF4kYKTijS67Ek0sww/fyBXb3lia2h3rmBR8Hs+aTXs=";
+    hash = "sha256-9+YzWpt5mo6MIM96oD01akL0WsiPzhVAXnk7ynC8Lb8=";
   };
 
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    hash = "sha256-796brBsfwnZfdC2NdpaaA9BEE6SZSzU9j0cqOFJMiow=";
+  };
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
     (replaceVars ./darwin.patch {
       darwin-frameworks = "${apple-sdk.sdkroot}/System/Library/Frameworks";
@@ -27,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    zig_0_16
+    zig
   ];
 
   buildInputs = [
@@ -43,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ heisfer ];
     mainProgram = "zigfetch";
-    inherit (zig_0_16.meta) platforms;
+    inherit (zig.meta) platforms;
     # last successful hydra build on darwin was in 2025
     broken = stdenv.hostPlatform.isDarwin;
   };
