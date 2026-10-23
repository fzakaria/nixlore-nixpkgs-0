From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 155.0.8059.84 -> 156.0.8078.47
Date: Fri, 23 Oct 2026 18:50:15 +0000
Message-ID: <576960.c6372346827@nixpkgs.nixlore.dev>
In-Reply-To: <576960@nixpkgs.nixlore.dev>
References: <576960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576960#issuecomment-6372346827
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi I have the following diff ready if you change your mind or `NIX_CURL_FLAGS` doesn't work for some reason:

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 235d2ec696f9..91434a90281e 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   fetchFromGitiles,
   fetchNpmDeps,
+  fetchgit,
   fetchzip,
   rustPlatform,
   buildGoModule,
@@ -361,10 +362,32 @@ let
   rustcVersion = buildPackages.rustc.version;
   llvmVersion = buildPackages.rustc.llvmPackages.llvm.version;
 
+  # Use fetchgit where fetchFromGitiles is currently causing issues:
+  # See https://issues.chromium.org/issues/576745302
+  # and https://github.com/NixOS/nixpkgs/pull/576960
+  # We use rev as identifier because it is unique and for some
+  # reason other revs of the same repository work just fine.
+  fetcher =
+    args:
+    if
+      lib.elem args.rev [
+        "9f796802e5d633c96dbe97e0b6683d5e62594f9f"
+        "5dc9f1afd38a8ac2b26b1972eb4fc1bbd5754e8c"
+      ]
+    then
+      fetchgit args
+    else
+      fetchFromGitiles args;
+
   chromiumDeps = lib.mapAttrs (
     path: args:
-    fetchFromGitiles (
-      removeAttrs args [ "recompress" ]
+    fetcher (
+      {
+        # force fetchgit to default to the same name as fetchFromGitiles
+        # so the store path stays the same with either fetcher
+        name = "source";
+      }
+      // removeAttrs args [ "recompress" ]
       // lib.optionalAttrs args.recompress or false {
         name = "source.tar.zstd";
         downloadToTemp = false;

```
