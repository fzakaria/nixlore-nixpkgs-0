From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] symlinkJoin: args_ -> args
Date: Tue, 10 Feb 2026 22:48:33 +0000
Message-ID: <489233.patch.6924e4ab3a03@nixpkgs.nixlore.dev>
In-Reply-To: <489233@nixpkgs.nixlore.dev>
References: <489233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489233/commits/6924e4ab3a03b1da20d348d4db926a63b916c133
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index a27deb49740f..a8f6c34cd20a 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -584,12 +584,12 @@ rec {
 
     extendDrvArgs =
       finalAttrs:
-      args_@{
+      args@{
         name ?
           assert lib.assertMsg (
-            args_ ? pname && args_ ? version
+            args ? pname && args ? version
           ) "symlinkJoin requires either a `name` OR `pname` and `version`";
-          "${args_.pname}-${args_.version}",
+          "${args.pname}-${args.version}",
         paths,
         stripPrefix ? "",
         preferLocalBuild ? true,
@@ -634,12 +634,15 @@ rec {
           ${postBuild}
         '';
       }
-      // lib.optionalAttrs (!args_ ? meta) {
+      // lib.optionalAttrs (!args ? meta) {
         pos =
           let
-            args = builtins.attrNames args_;
+            argNames = builtins.attrNames args;
           in
-          if builtins.length args > 0 then builtins.unsafeGetAttrPos (builtins.head args) args_ else null;
+          if builtins.length argNames > 0 then
+            builtins.unsafeGetAttrPos (builtins.head argNames) args
+          else
+            null;
       };
   };
 
