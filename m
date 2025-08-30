From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixf-diagnose: add update script
Date: Sat, 30 Aug 2025 12:58:01 +0000
Message-ID: <438615.patch.0368011b1018@nixpkgs.nixlore.dev>
In-Reply-To: <438615@nixpkgs.nixlore.dev>
References: <438615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438615/commits/0368011b1018dcf0c992534f562074deb3df992b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow running locally:

```
nix-shell maintainers/scripts/update.nix --argstr package nixf-diagnose
```
---
 pkgs/by-name/ni/nixf-diagnose/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nixf-diagnose/package.nix b/pkgs/by-name/ni/nixf-diagnose/package.nix
index 6cb833755301..6da4a83c4144 100644
--- a/pkgs/by-name/ni/nixf-diagnose/package.nix
+++ b/pkgs/by-name/ni/nixf-diagnose/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   nixf,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-nrr2/lTWPyH7MsG2hSMJjbFCpHsKWINEP8jwSYPhocg=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CLI wrapper for nixf-tidy with fancy diagnostic output";
     mainProgram = "nixf-diagnose";
