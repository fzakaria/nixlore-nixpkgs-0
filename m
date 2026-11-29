From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: allow local networking on darwin
Date: Sun, 29 Nov 2026 11:50:37 +0000
Message-ID: <594999.patch.3cf2bf250927@nixpkgs.nixlore.dev>
In-Reply-To: <594999@nixpkgs.nixlore.dev>
References: <594999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594999/commits/3cf2bf250927d16826c8315e66ff92f04d7a623f
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 03337d6981c8..7d889a202121 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -95,6 +95,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       installShellCompletion target/dist/lx.{bash,fish} --zsh target/dist/_lx
   '';
 
+  # unit tests bind localhost
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Luxurious package manager for Lua";
     longDescription = ''
