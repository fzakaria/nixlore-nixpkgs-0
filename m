From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dasel: 2.8.1 -> 3.3.0
Date: Thu, 26 Feb 2026 05:05:03 +0000
Message-ID: <494240.patch.32d520b8b3ec@nixpkgs.nixlore.dev>
In-Reply-To: <494240@nixpkgs.nixlore.dev>
References: <494240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494240/commits/32d520b8b3ec58cfc859d87f8a61134ffeb0e135
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a major version bump with breaking changes.

The interface changed a lot, so I fixed the `installCheckPhase` script.

I removed shell completions since they have been dropped upstream,
there's an issue to bring them back:
https://github.com/TomWright/dasel/issues/497
---
 pkgs/by-name/da/dasel/package.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/da/dasel/package.nix b/pkgs/by-name/da/dasel/package.nix
index 02aaba131862..ee0843778331 100644
--- a/pkgs/by-name/da/dasel/package.nix
+++ b/pkgs/by-name/da/dasel/package.nix
@@ -3,43 +3,33 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "dasel";
-  version = "2.8.1";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "TomWright";
     repo = "dasel";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vq4lRCsqD2hmQw0yH84Wji5LeJ/aiMGJJIyCDvATA+I=";
+    hash = "sha256-3gLOAca5C4HfLqmF+1c1fDytA58JNml+18FYsWUhIQ0=";
   };
 
-  vendorHash = "sha256-edyFs5oURklkqsTF7JA1in3XteSBx/6YEVu4MjIcGN4=";
+  vendorHash = "sha256-hHxEE0xNSP4wnT5B13BAxUPpdIWs8v7KF1MuISfaYBE=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/tomwright/dasel/v2/internal.Version=${finalAttrs.version}"
+    "-X github.com/tomwright/dasel/v3/internal.Version=v${finalAttrs.version}"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd dasel \
-      --bash <($out/bin/dasel completion bash) \
-      --fish <($out/bin/dasel completion fish) \
-      --zsh <($out/bin/dasel completion zsh)
-  '';
-
   doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   installCheckPhase = ''
     runHook preInstallCheck
-    if [[ $($out/bin/dasel --version) == "dasel version ${finalAttrs.version}" ]]; then
+    if [[ $($out/bin/dasel version) == "v${finalAttrs.version}" ]]; then
       echo '{ "my": { "favourites": { "colour": "blue" } } }' \
-        | $out/bin/dasel put -t json -r json -t string -v "red" "my.favourites.colour" \
+        | $out/bin/dasel -i json 'my.favourites.colour = "red"' \
         | grep "red"
     else
       return 1
