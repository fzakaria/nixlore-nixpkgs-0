From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] requireFile: Clean up `name` handling
Date: Mon, 09 Feb 2026 19:17:52 +0000
Message-ID: <488830.patch.7269554f7321@nixpkgs.nixlore.dev>
In-Reply-To: <488830@nixpkgs.nixlore.dev>
References: <488830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488830/commits/7269554f7321f94dd16b6b46cde8d2b53f1d249c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `finalAttrs` is coherently used, and meta.position should
work better with it
---
 .../trivial-builders/default.nix              | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index f761be5f5ffa..bd8e0c7c781b 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -931,7 +931,7 @@ rec {
         url ? null,
         message ? null,
         hashMode ? "flat",
-      }:
+      }@args:
       assert lib.assertMsg (
         sha1 == null
       ) "sha1 is insecure, and collisions can be bought online. Do not use it.";
@@ -950,19 +950,15 @@ rec {
             message
           else
             ''
-              Unfortunately, we cannot download file ${name_} automatically.
+              Unfortunately, we cannot download file ${finalAttrs.name} automatically.
               Please go to ${url} to download it yourself, and add it to the Nix store
               using either
-                nix-store --add-fixed ${hashAlgo} ${name_}
-              or
-                nix-prefetch-url --type ${hashAlgo} file:///path/to/${name_}
+                nix-prefetch-url ${if url != null then url else "https://website.com/path/to/${finalAttrs.name}"}
+              or if already downloaded
+                nix-prefetch-url file:///path/to/${finalAttrs.name}
             '';
-
-        # If a name is not provided, use the basename of the url
-        name_ = if name == null then baseNameOf (toString url) else name;
       in
       {
-        name = name_;
         outputHashMode = hashMode;
         outputHashAlgo = if hash != null then "" else "sha256";
         outputHash = if hash != null then hash else sha256;
@@ -978,7 +974,18 @@ rec {
           _EOF_
           exit 1
         '';
-      };
+      }
+      // (lib.optionalAttrs (name == null) {
+        # The case of providing `url`, but not `name`. This has
+        # weird interactions with the positoining system
+
+        # When we set `name` explicitly here, we override where the
+        # position is read from. So we must fix it here.
+        pos = lib.unsafeGetAttrPos "url" args;
+
+        # If a name is not provided, use the basename of the url
+        name = builtins.warn "providing a URL without a name is deprecated" baseNameOf (toString url);
+      });
   };
 
   # TODO: move copyPathToStore docs to the Nixpkgs manual
