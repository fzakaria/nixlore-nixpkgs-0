From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] tealdeer: use system CA certificates
Date: Wed, 11 Nov 2026 09:14:57 +0000
Message-ID: <586630.patch.67af31f1c871@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/67af31f1c871a1e78f56752b3960b1cb652e0e86
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55a558e525fec27576767fff82f76134e5bd9f9b)
---
 pkgs/by-name/te/tealdeer/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tealdeer/package.nix b/pkgs/by-name/te/tealdeer/package.nix
index d59503e7d495..599387ff456c 100644
--- a/pkgs/by-name/te/tealdeer/package.nix
+++ b/pkgs/by-name/te/tealdeer/package.nix
@@ -20,6 +20,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  # "rustls-with-webpki-roots" is enabled by default
+  # Enforce native roots so tealdeer uses system cacert updates
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "rustls-with-native-roots"
+  ];
+
   postInstall = ''
     installShellCompletion --cmd tldr \
       --bash completion/bash_tealdeer \
@@ -28,7 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   # Disable tests that require Internet access:
-  checkFeatures = [ "ignore-online-tests" ];
+  checkFeatures = [
+    "ignore-online-tests"
+  ]
+  ++ finalAttrs.buildFeatures;
   # tealdeer requires --test-threads=1
   dontUseCargoParallelTests = true;
 
