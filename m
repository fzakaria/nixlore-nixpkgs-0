From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopware-cli: 0.19.5 -> 0.22.1
Date: Sat, 05 Dec 2026 13:01:05 +0000
Message-ID: <597917.patch.8abbd8ff830c@nixpkgs.nixlore.dev>
In-Reply-To: <597917@nixpkgs.nixlore.dev>
References: <597917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597917/commits/8abbd8ff830ceaa919735f59d9de93c596793251
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shopware/shopware-cli/releases/tag/0.22.1
Diff: https://github.com/shopware/shopware-cli/compare/0.19.5...0.22.1
---
 pkgs/by-name/sh/shopware-cli/package.nix | 26 +++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shopware-cli/package.nix b/pkgs/by-name/sh/shopware-cli/package.nix
index d7579c7a962c..699b25ebf2ba 100644
--- a/pkgs/by-name/sh/shopware-cli/package.nix
+++ b/pkgs/by-name/sh/shopware-cli/package.nix
@@ -7,16 +7,17 @@
   makeWrapper,
   dart-sass,
   git,
+  coreutils,
 }:
 
 buildGo127Module (finalAttrs: {
   pname = "shopware-cli";
-  version = "0.19.5";
+  version = "0.22.1";
   src = fetchFromGitHub {
     repo = "shopware-cli";
     owner = "shopware";
     tag = finalAttrs.version;
-    hash = "sha256-fvvGojs+NZdtz56LnIadtvQiUo8meQ72o7jytS/bnJ4=";
+    hash = "sha256-RtqXqcK3sEbYsq7ZVehpS2wE6n534WmxuWp1goKN5Bw=";
   };
 
   nativeBuildInputs = [
@@ -26,9 +27,10 @@ buildGo127Module (finalAttrs: {
   nativeCheckInputs = [
     git
     dart-sass
+    coreutils
   ];
 
-  vendorHash = "sha256-quTZYiVyFtK0esZ2GryF9XbOXTUJ0xRXUyTM3EtFehw=";
+  vendorHash = "sha256-IX/Mzw97HbGje7i+tiGK3IQAmdauPftDNW88y0T3/b0=";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd shopware-cli \
@@ -42,6 +44,24 @@ buildGo127Module (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ dart-sass ]}
   '';
 
+  # Fix checks that expect /bin/<tools>, these paths don't exist during nix-build
+  preCheck = ''
+    substituteInPlace ./internal/verifier/cancellation_test.go \
+      --replace-fail "/bin/sleep" "${coreutils}/bin/sleep"
+
+    substituteInPlace ./internal/verifier/composer_test.go \
+      --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir" \
+      --replace-fail "/bin/sleep" "${coreutils}/bin/sleep" \
+      --replace-fail "/bin/rm" "${coreutils}/bin/rm"
+
+    substituteInPlace ./internal/verifier/invocation_test.go \
+      --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir" \
+      --replace-fail "/bin/cat" "${coreutils}/bin/cat"
+
+    substituteInPlace ./internal/verifier/rector_test.go \
+      --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
+  '';
+
   ldflags = [
     "-s"
     "-w"
