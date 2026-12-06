From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/53] cargo-minimal-versions: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:18 +0000
Message-ID: <598188.patch.1a819735924a@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/1a819735924a433e027f2f6bae09805b2f3eb2a0
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-minimal-versions/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-minimal-versions/package.nix b/pkgs/by-name/ca/cargo-minimal-versions/package.nix
index a8b9ef145ba5..500431864d2b 100644
--- a/pkgs/by-name/ca/cargo-minimal-versions/package.nix
+++ b/pkgs/by-name/ca/cargo-minimal-versions/package.nix
@@ -41,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Cargo subcommand for proper use of -Z minimal-versions and -Z direct-minimal-versions";
     mainProgram = "cargo-minimal-versions";
