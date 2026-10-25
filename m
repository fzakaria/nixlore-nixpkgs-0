From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] losslesscut: remove yarn-berry yarn.lock version workaround (for 3.70.1)
Date: Sun, 25 Oct 2026 13:36:36 +0000
Message-ID: <578801.patch.f5038ad169b1@nixpkgs.nixlore.dev>
In-Reply-To: <578801@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801/commits/f5038ad169b1be9b35ca89bcf3115dfd286585cb
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/package.nix    | 16 ----------------
 pkgs/by-name/lo/losslesscut/yarn-fix.patch | 13 -------------
 2 files changed, 29 deletions(-)
 delete mode 100644 pkgs/by-name/lo/losslesscut/yarn-fix.patch

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index f8470d4d10b6..816f3ef12d32 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -26,22 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "lossless-cut";
     tag = "v${finalAttrs.version}";
     hash = "sha256-N53B2qylJR163M5FEg8qLGazxTio3E7GTfGJXvvLQ9s=";
-
-    # Remove after upstream updates to Yarn 4.15
-    # https://github.com/mifi/lossless-cut/blob/master/package.json#L492
-    postFetch = ''
-      cd $out
-      patch -p1 < ${
-        (substitute {
-          src = ./yarn-fix.patch;
-          substitutions = [
-            "--replace-fail"
-            "YARN_LOCKFILE_VERSION_PLACEHOLDER"
-            yarn-berry.lockfileVersion
-          ];
-        })
-      }
-    '';
   };
 
   patches = [
diff --git a/pkgs/by-name/lo/losslesscut/yarn-fix.patch b/pkgs/by-name/lo/losslesscut/yarn-fix.patch
deleted file mode 100644
index 82a6782e429c..000000000000
--- a/pkgs/by-name/lo/losslesscut/yarn-fix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git i/yarn.lock w/yarn.lock
-index 1e4550e7..6a2e770c 100644
---- i/yarn.lock
-+++ w/yarn.lock
-@@ -2,7 +2,7 @@
- # Manual changes might be lost - proceed with caution!
- 
- __metadata:
--  version: 8
-+  version: YARN_LOCKFILE_VERSION_PLACEHOLDER
-   cacheKey: 10
- 
- "7zip-bin@npm:~5.2.0":
