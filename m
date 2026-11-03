From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tealdeer: use system CA certificates
Date: Tue, 03 Nov 2026 00:36:55 +0000
Message-ID: <582486.patch.55a558e525fe@nixpkgs.nixlore.dev>
In-Reply-To: <582486@nixpkgs.nixlore.dev>
References: <582486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582486/commits/55a558e525fec27576767fff82f76134e5bd9f9b
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tealdeer/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tealdeer/package.nix b/pkgs/by-name/te/tealdeer/package.nix
index 5fc5ae3d8898..b96bffabaaf7 100644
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
 
