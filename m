From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] github-desktop: update with nix-update --custom-dep
Date: Sat, 23 May 2026 23:01:48 +0000
Message-ID: <523480.patch.3a709ae57328@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/3a709ae573287ff846b98a3236bd5e7b6a7836cb
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-desktop/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
index 9d08e9e35d65..d28c0abee563 100644
--- a/pkgs/by-name/gi/github-desktop/package.nix
+++ b/pkgs/by-name/gi/github-desktop/package.nix
@@ -24,7 +24,6 @@
   libsecret,
   curl,
 
-  _experimental-update-script-combinators,
   nix-update-script,
 }:
 
@@ -182,16 +181,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit (finalAttrs) cacheRoot cacheApp;
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script {
-        extraArgs = [
-          "--version-regex"
-          ''^release-(\d\.\d\.\d)$''
-        ];
-      })
-      # TODO: in the future, use `nix-update --custom-dep`.
-      ./update-yarn-caches.sh
-    ];
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        ''^release-(\d+\.\d+\.\d+)$''
+        "--custom-dep"
+        "cacheRoot"
+        "--custom-dep"
+        "cacheApp"
+      ];
+    };
   };
 
   meta = {
