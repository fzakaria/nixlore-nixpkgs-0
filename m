From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] jetbrains.pycharm-community-bin: mark as insecure
Date: Mon, 16 Feb 2026 12:12:59 +0000
Message-ID: <491013.patch.ff5661931684@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/ff5661931684911d777ee59feb77eacdeabaacaf
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: package is no longer in master; no relevant commit on master
---
 pkgs/applications/editors/jetbrains/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 234546936588..7a92f2618e5a 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -416,9 +416,17 @@ in
   pycharm-community-bin =
     lib.warnOnInstantiate
       "pycharm-community-bin: PyCharm Community has been discontinued by Jetbrains. This binary build is no longer updated. Switch to 'jetbrains.pycharm-oss' for open source builds (from source) or 'jetbrains.pycharm' for commercial builds (binary, unfree). See: https://blog.jetbrains.com/pycharm/2025/04/pycharm-2025"
-      (buildPycharm {
-        pname = "pycharm-community";
-      });
+      (
+        (buildPycharm {
+          pname = "pycharm-community";
+        }).overrideAttrs
+          (
+            finalAttrs: previousAttrs: {
+              # https://github.com/NixOS/nixpkgs/issues/488993
+              meta.knownVulnerabilities = [ "CVE-2026-25847" ];
+            }
+          )
+      );
 
   pycharm-community-src = lib.warnOnInstantiate "jetbrains.idea-community-src: PyCharm Community has been discontinued by Jetbrains. This is now an alias for 'jetbrains.pycharm-oss', the Open Source build of PyCharm. See: https://blog.jetbrains.com/pycharm/2025/04/pycharm-2025" _pycharm-oss;
 
