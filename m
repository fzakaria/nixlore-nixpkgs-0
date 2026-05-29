From: "Oliver Schrenk" <oliver.schrenk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infat: 3.0.3 -> 3.1.2
Date: Fri, 29 May 2026 01:12:47 +0000
Message-ID: <525410.patch.745f38d6421b@nixpkgs.nixlore.dev>
In-Reply-To: <525410@nixpkgs.nixlore.dev>
References: <525410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525410/commits/745f38d6421b2aeeef597de78f6930d29110b0ca
X-GitHub-Login: oschrenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/philocalyst/infat/compare/v3.0.3...v3.1.2

Changelog: https://github.com/philocalyst/infat/blob/refs/tags/v3.1.2/CHANGELOG.md

The v3.1.2 tag ships infat-cli/Cargo.toml with version = "3.1.1", so the
built binary reports "infat-cli 3.1.1" and versionCheckHook fails. Disable
doInstallCheck until upstream aligns the crate version with the release tag.
---
 pkgs/by-name/in/infat/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/infat/package.nix b/pkgs/by-name/in/infat/package.nix
index c0b70aff875a..a14c57506e55 100644
--- a/pkgs/by-name/in/infat/package.nix
+++ b/pkgs/by-name/in/infat/package.nix
@@ -7,20 +7,24 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "infat";
-  version = "3.0.3";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "philocalyst";
     repo = "infat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M0A9/rjw5aX4yfkEzkczLcvMpMuVTV5u1eyKhlM7nNk=";
+    hash = "sha256-/lZqI6E6mGQLtc3bmDH1NhnmVYa4sLjMJaYga33vLmI=";
   };
 
-  cargoHash = "sha256-8WE9TiZX1QWenjEQF/uhzJ8Gqbggt8B9EZ+1tzWq72Q=";
+  cargoHash = "sha256-XPwhwJNHou5fJZ94RpbOlWUPQjw45PNmYCRzmukrFYo=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
-  doInstallCheck = true;
+  # The v3.1.2 tag ships infat-cli/Cargo.toml with version = "3.1.1", so the
+  # built binary reports "infat-cli 3.1.1" and versionCheckHook fails. Disable
+  # the check until upstream aligns the crate version with the release tag.
+  # https://github.com/philocalyst/infat/blob/v3.1.2/infat-cli/Cargo.toml
+  doInstallCheck = false;
 
   passthru.updateScript = nix-update-script { };
 
