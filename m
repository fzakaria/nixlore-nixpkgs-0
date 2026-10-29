From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humility: enable structuredAttrs
Date: Thu, 29 Oct 2026 11:24:01 +0000
Message-ID: <580473.patch.e534d9bdcc2c@nixpkgs.nixlore.dev>
In-Reply-To: <580473@nixpkgs.nixlore.dev>
References: <580473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580473/commits/e534d9bdcc2c120dd1ba96fd90b7fe970748b7ee
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/humility/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/humility/package.nix b/pkgs/by-name/hu/humility/package.nix
index 2dfa7dd81007..aadf39997ccb 100644
--- a/pkgs/by-name/hu/humility/package.nix
+++ b/pkgs/by-name/hu/humility/package.nix
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage {
   pname = "humility";
   version = "0-unstable-2025-02-25";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     cargo-readme
@@ -31,7 +33,7 @@ rustPlatform.buildRustPackage {
   cargoHash = "sha256-GZkHPoDKiqTVwRAWXXbELXC1I/KRO+9sshY8/rGbA4A=";
 
   # Prevent building and installing xtask, as it's a developer utility not intended for the end user
-  cargoBuildFlags = [ "-p humility-cli" ];
+  cargoBuildFlags = [ "--package=humility-cli" ];
 
   meta = {
     description = "Debugger for Hubris";
