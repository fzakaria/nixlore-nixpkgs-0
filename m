From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitex: enable structuredAttrs
Date: Tue, 03 Nov 2026 08:53:12 +0000
Message-ID: <582590.patch.c72fc518dfc3@nixpkgs.nixlore.dev>
In-Reply-To: <582590@nixpkgs.nixlore.dev>
References: <582590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582590/commits/c72fc518dfc3a36e0bd6492a0529eabc82213744
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitex/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mitex/package.nix b/pkgs/by-name/mi/mitex/package.nix
index f00f6119cdd0..beb82d33286c 100644
--- a/pkgs/by-name/mi/mitex/package.nix
+++ b/pkgs/by-name/mi/mitex/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mitex";
   version = "0.2.7";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mitex-rs";
     repo = "mitex";
@@ -24,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildAndTestSubdir = "crates/mitex-cli";
 
-  cargoBuildFlags = [ "--features generate-spec" ];
+  cargoBuildFlags = [ "--features=generate-spec" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
