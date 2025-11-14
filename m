From: "Erik Giorgis" <10909886+threddast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-local: install shell completions
Date: Fri, 14 Nov 2025 18:05:49 +0000
Message-ID: <461653.patch.a7a16a887fd7@nixpkgs.nixlore.dev>
In-Reply-To: <461653@nixpkgs.nixlore.dev>
References: <461653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461653/commits/a7a16a887fd7cec891277d6935172ac765515cf2
X-GitHub-Login: threddast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-local/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
index 3c9aff0d47b6..015aa80cb78f 100644
--- a/pkgs/by-name/gi/gitlab-ci-local/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-local/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   buildNpmPackage,
   fetchFromGitHub,
   lib,
@@ -31,6 +32,10 @@ buildNpmPackage rec {
     # remove cleanup which runs git commands
     substituteInPlace package.json \
       --replace-fail "npm run cleanup" "true"
+
+    # set a script name to avoid yargs using index.js as $0
+    substituteInPlace src/handler.ts src/index.ts \
+      --replace-fail 'yargs(process.argv.slice(2))' 'yargs(process.argv.slice(2)).scriptName("gitlab-ci-local")'
   '';
 
   postInstall = ''
@@ -41,6 +46,11 @@ buildNpmPackage rec {
           gitMinimal
         ]
       }"
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd gitlab-ci-local \
+      --bash <(SHELL=bash $out/bin/gitlab-ci-local --completion) \
+      --zsh <(SHELL=zsh $out/bin/gitlab-ci-local --completion)
   '';
 
   passthru = {
