From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost-desktop: apply patchelf to the bundled koffi binary
Date: Mon, 17 Aug 2026 16:41:48 +0000
Message-ID: <553674.patch.8fc684a5709d@nixpkgs.nixlore.dev>
In-Reply-To: <553674@nixpkgs.nixlore.dev>
References: <553674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553674/commits/8fc684a5709d85d072051485f26c12077b344f8d
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 054c708a449e..deda2318d039 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildNpmPackage,
   electron_43,
+  autoPatchelfHook,
   makeWrapper,
   testers,
   mattermost-desktop,
@@ -29,7 +30,17 @@ buildNpmPackage rec {
   npmBuildScript = "build-prod";
   makeCacheWritable = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    # The package uses a pre-built binary Node.js module.
+    autoPatchelfHook
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];
+
+  buildInputs = [
+    stdenv.cc.cc
+  ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
@@ -103,6 +114,10 @@ buildNpmPackage rec {
     platforms = electron.meta.platforms;
     # https://github.com/NixOS/nixpkgs/issues/430763
     broken = stdenv.hostPlatform.isDarwin;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
     maintainers = with lib.maintainers; [
       joko
       liff
