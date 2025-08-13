From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: add missing hook to install shell files
Date: Wed, 13 Aug 2025 14:47:11 +0000
Message-ID: <433416.patch.2974f70faed9@nixpkgs.nixlore.dev>
In-Reply-To: <433416@nixpkgs.nixlore.dev>
References: <433416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433416/commits/2974f70faed9836949a9710bd125334b061e8806
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 0f40eb01ed00..eff278517169 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -70,6 +70,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargo xtask dist-completions
   '';
 
+  postInstall = ''
+    installManPage target/dist/lx.1
+    installShellCompletion target/dist/lx.{bash,fish} --zsh target/dist/_lx
+  '';
+
   meta = {
     description = "Luxurious package manager for Lua";
     longDescription = ''
