From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] lib/strings/makeSearchPathOutput: partially apply primops
Date: Sat, 24 Oct 2026 03:23:24 +0000
Message-ID: <578148.patch.9aa6d521fb9f@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/9aa6d521fb9fc23e64e2b2ec3c6396b5cd84dbcb
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 6f4f2d11325e..530ae26a1f78 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -634,14 +634,18 @@ rec {
     :::
   */
   makeSearchPathOutput =
+    let
+      concatColons = concatStringsSep ":";
+    in
     output:
     let
       getOutput' = getOutput output;
     in
-    subDir: pkgs:
-    concatStringsSep ":" (
-      concatMap (path: if path != null then [ (getOutput' path + "/" + subDir) ] else [ ]) pkgs
-    );
+    subDir:
+    let
+      concatPaths = concatMap (path: if path != null then [ (getOutput' path + "/" + subDir) ] else [ ]);
+    in
+    paths: concatColons (concatPaths paths);
 
   /**
     Construct a library search path (such as RPATH) containing the
