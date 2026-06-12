From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] factor: deploy script prints its path handling version differences
Date: Fri, 12 Jun 2026 21:02:52 +0000
Message-ID: <531149.patch.4da966059e53@nixpkgs.nixlore.dev>
In-Reply-To: <531149@nixpkgs.nixlore.dev>
References: <531149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531149/commits/4da966059e53128ca9946ba180b7ba0fc7071738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 0.101 & on non-macOS builds, Factor added a .out extension to
deployments. The current Nix derivation is built with path assumptions
in mind. Rather than running switch-cases on versions+OS or relying on
globbing in the shell scripts, the deploy script has been modified to
print its resolved deploy path to a file so that the build can continue
knowing exactly where the files are / should go. This handles both with
& without .out extension as the tests pass on 0.99, 0.100, & 0.101.

(cherry picked from commit 7aaa9694b89a3027bb716fa2f6e339d08aadc231)
---
 .../factor-lang/mk-factor-application.nix      | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
index 4c76a6d99aec..d191e973285a 100644
--- a/pkgs/development/compilers/factor-lang/mk-factor-application.nix
+++ b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
@@ -44,10 +44,15 @@ in
               file-name dup reload deploy
           ] bi ;
 
+      ! Factor 0.101 added a .out extension on not macOS. Rather than
+      ! having shell scripts dealing path name changes per-OS &
+      ! per-version, the deploy script prints its deploy path to a file.
       : deploy-vocab ( path/vocab path/target -- )
           normalize-path deploy-directory set
           f open-directory-after-deploy? set
-          load-and-deploy ;
+          dup file-name
+          [ load-and-deploy ] dip
+          deploy-path "deploy-path.txt" utf8 set-file-contents ;
 
       : deploy-me ( -- )
           command-line get dup length 2 = [
@@ -97,8 +102,15 @@ in
         mkdir -p "$out/lib/factor" "$TMPDIR/.cache"
         export XDG_CACHE_HOME="$TMPDIR/.cache"
 
+        # Deploy script writes the deploy path to to $PWD/deploy-path.txt
         factor "${deployScript}" "./$vocabName" "$out/lib/factor"
-        cp "$TMPDIR/factor-temp"/*.image "$out/lib/factor/$vocabBaseName"
+        deploy_path=$(cat "$PWD/deploy-path.txt")
+        if [ ! -x "$deploy_path" ]; then
+          echo "Not a valid deploy path for Factor: $deploy_path"
+          exit 1
+        fi
+
+        cp "$TMPDIR/factor-temp"/*.image "$(dirname "$deploy_path")/$(basename "$deploy_path").image"
         runHook postBuild
       '';
 
@@ -119,7 +131,7 @@ in
           appendToVar makeWrapperArgs --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath wrapped-factor.runtimeLibs}"
         ''}
         mkdir -p "$out/bin"
-        makeWrapper "$out/lib/factor/$vocabBaseName/$vocabBaseName" \
+        makeWrapper "$deploy_path" \
           "$out/bin/$binName" \
           --prefix PATH : "${lib.makeBinPath runtimePaths}" \
           "''${makeWrapperArgs[@]}"
