From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipenv: use cacert bundle instead of vendored CA bundle
Date: Sat, 24 Oct 2026 22:46:32 +0000
Message-ID: <578553.patch.8c8f6f6ac16c@nixpkgs.nixlore.dev>
In-Reply-To: <578553@nixpkgs.nixlore.dev>
References: <578553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578553/commits/8c8f6f6ac16c27ff7e0370099cc73f430230b713
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/by-name/pi/pipenv/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pipenv/package.nix b/pkgs/by-name/pi/pipenv/package.nix
index f625406ec75d..db8fb4cb0593 100644
--- a/pkgs/by-name/pi/pipenv/package.nix
+++ b/pkgs/by-name/pi/pipenv/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  cacert,
   python3,
   fetchFromGitHub,
   installShellFiles,
@@ -99,7 +100,12 @@ buildPythonApplication rec {
     '';
   };
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  postInstall = ''
+    rm $out/${python3.sitePackages}/pipenv/patched/pip/_vendor/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt \
+      $out/${python3.sitePackages}/pipenv/patched/pip/_vendor/certifi/cacert.pem
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd pipenv \
       --bash <(_PIPENV_COMPLETE=bash_source $out/bin/pipenv) \
       --zsh <(_PIPENV_COMPLETE=zsh_source $out/bin/pipenv) \
