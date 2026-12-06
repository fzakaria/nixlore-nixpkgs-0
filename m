From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/53] witx-codegen: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:41 +0000
Message-ID: <598188.patch.16209e26d005@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/16209e26d0053ee5bb37d99e66fe6d2463607308
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/witx-codegen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/witx-codegen/package.nix b/pkgs/by-name/wi/witx-codegen/package.nix
index 2f64e64756c9..baef09db8c4d 100644
--- a/pkgs/by-name/wi/witx-codegen/package.nix
+++ b/pkgs/by-name/wi/witx-codegen/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
 
   meta = {
     description = "WITX code and documentation generator for AssemblyScript, Zig, Rust and more";
