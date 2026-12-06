From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/53] rusty-bash: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:35 +0000
Message-ID: <598188.patch.38b0a178fd97@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/38b0a178fd97e1c0c165301f4ee56f97961e0fb2
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-bash/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rusty-bash/package.nix b/pkgs/by-name/ru/rusty-bash/package.nix
index 9b21227fe1b0..85af3df70814 100644
--- a/pkgs/by-name/ru/rusty-bash/package.nix
+++ b/pkgs/by-name/ru/rusty-bash/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoLock.lockFile = ./Cargo.lock;
 
   passthru.shellPath = "/bin/sush";
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
 
   meta = {
     description = "Bash written with Rust, a.k.a. sushi shell";
