From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minijinja: enable structuredAttrs
Date: Sat, 07 Nov 2026 13:53:39 +0000
Message-ID: <584495.patch.02a90e53a035@nixpkgs.nixlore.dev>
In-Reply-To: <584495@nixpkgs.nixlore.dev>
References: <584495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584495/commits/02a90e53a03501fab185352fdf2182223150d5b6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minijinja/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minijinja/package.nix b/pkgs/by-name/mi/minijinja/package.nix
index a6f30593cfe4..5c947e274fbb 100644
--- a/pkgs/by-name/mi/minijinja/package.nix
+++ b/pkgs/by-name/mi/minijinja/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "minijinja";
   version = "3.0.5";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mitsuhiko";
     repo = "minijinja";
@@ -20,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # The tests relies on the presence of network connection
   doCheck = false;
 
-  cargoBuildFlags = "--bin minijinja-cli";
+  cargoBuildFlags = [ "--bin=minijinja-cli" ];
 
   meta = {
     description = "Command Line Utility to render MiniJinja/Jinja2 templates";
