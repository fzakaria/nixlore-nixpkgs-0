From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] lib/strings/makeSearchPath: partially apply primops
Date: Sat, 24 Oct 2026 03:23:23 +0000
Message-ID: <578148.patch.dcf58a661a17@nixpkgs.nixlore.dev>
In-Reply-To: <578148@nixpkgs.nixlore.dev>
References: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148/commits/dcf58a661a17904dc78bf0ec7a37af732485d6b3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 13ac184aae98..6f4f2d11325e 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -589,10 +589,14 @@ rec {
     :::
   */
   makeSearchPath =
-    subDir: paths:
-    concatStringsSep ":" (
-      concatMap (path: if path != null then [ (path + "/" + subDir) ] else [ ]) paths
-    );
+    let
+      concatColons = concatStringsSep ":";
+    in
+    subDir:
+    let
+      concatPaths = concatMap (path: if path != null then [ (path + "/" + subDir) ] else [ ]);
+    in
+    paths: concatColons (concatPaths paths);
 
   /**
     Construct a Unix-style search path by appending the given
