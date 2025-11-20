From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] sentry-cli: add updateScript
Date: Thu, 20 Nov 2025 17:06:08 +0000
Message-ID: <463522.patch.5a1fa2371ec2@nixpkgs.nixlore.dev>
In-Reply-To: <463522@nixpkgs.nixlore.dev>
References: <463522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463522/commits/5a1fa2371ec286991323a2a22c5fab3bf00e1ec0
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 95e3ffcc5e2b..d28e01fd0c1d 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -10,6 +10,7 @@
   swiftpm,
   replaceVars,
   gitMinimal,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -63,6 +64,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --zsh <($out/bin/sentry-cli completions zsh)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://docs.sentry.io/cli/";
     license = lib.licenses.bsd3;
