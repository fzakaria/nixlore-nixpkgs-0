From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wstunnel: enable structuredAttrs
Date: Mon, 16 Nov 2026 00:51:01 +0000
Message-ID: <588829.patch.314de27d97ee@nixpkgs.nixlore.dev>
In-Reply-To: <588829@nixpkgs.nixlore.dev>
References: <588829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588829/commits/314de27d97ee8fb7f1bdf303625733e25a9a1bf2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wstunnel/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
index 1052f8fe8d10..1845cf99da0d 100644
--- a/pkgs/by-name/ws/wstunnel/package.nix
+++ b/pkgs/by-name/ws/wstunnel/package.nix
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wstunnel";
   version = "11.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "erebe";
     repo = "wstunnel";
@@ -22,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-K6AQlANNkAm/vZhsQQZrN/QInF9AkAJkVFGoE9he3q4=";
 
-  cargoBuildFlags = [ "--package wstunnel-cli" ];
+  cargoBuildFlags = [ "--package=wstunnel-cli" ];
 
   nativeBuildInputs = [
     pkg-config
