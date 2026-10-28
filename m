From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formatjson5: enable structuredAttrs
Date: Wed, 28 Oct 2026 11:53:56 +0000
Message-ID: <580021.patch.3ae9a7a8d904@nixpkgs.nixlore.dev>
In-Reply-To: <580021@nixpkgs.nixlore.dev>
References: <580021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580021/commits/3ae9a7a8d90427e9677606721768f92380d844ff
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/formatjson5/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/formatjson5/package.nix b/pkgs/by-name/fo/formatjson5/package.nix
index 55cc640cf25d..4c1579d0f4be 100644
--- a/pkgs/by-name/fo/formatjson5/package.nix
+++ b/pkgs/by-name/fo/formatjson5/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage {
   pname = "formatjson5";
   version = "0.2.6";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "google";
     repo = "json5format";
@@ -38,7 +40,7 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-1CSt9dPVHdOqfQXio7/eXiDLWt+iOe6Qj+VtWblwSDE=";
 
-  cargoBuildFlags = [ "--example formatjson5" ];
+  cargoBuildFlags = [ "--example=formatjson5" ];
 
   postInstall =
     let
