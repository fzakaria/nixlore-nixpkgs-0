From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uutils-tar: fix updateScript
Date: Sat, 07 Mar 2026 05:29:45 +0000
Message-ID: <497454.patch.b17c8e219af0@nixpkgs.nixlore.dev>
In-Reply-To: <497454@nixpkgs.nixlore.dev>
References: <497454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497454/commits/b17c8e219af0ec98ab3666b94e6f368bffa6b26c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't match the "latest-commit" tag.
---
 pkgs/by-name/uu/uutils-tar/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
index 1528ce19f730..ba05cf72ec31 100644
--- a/pkgs/by-name/uu/uutils-tar/package.nix
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -21,7 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [ "--workspace" ];
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=^(?!latest-commit.*)(.*)$"
+    ];
   };
 
   meta = {
