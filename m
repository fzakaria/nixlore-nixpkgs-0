From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] sentry-cli: add versionCheckHook
Date: Thu, 20 Nov 2025 17:06:09 +0000
Message-ID: <463522.patch.0c431a2d61dc@nixpkgs.nixlore.dev>
In-Reply-To: <463522@nixpkgs.nixlore.dev>
References: <463522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463522/commits/0c431a2d61dc0c1628aeac497a4b2e0cacb0f119
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index d28e01fd0c1d..5c2583140d5e 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -10,6 +10,7 @@
   swiftpm,
   replaceVars,
   gitMinimal,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -64,6 +65,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --zsh <($out/bin/sentry-cli completions zsh)
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
