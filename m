From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] audiobookshelf: omit optional dependencies
Date: Wed, 21 Oct 2026 06:58:42 +0000
Message-ID: <576710.patch.afd2f7a0bbe6@nixpkgs.nixlore.dev>
In-Reply-To: <576710@nixpkgs.nixlore.dev>
References: <576710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576710/commits/afd2f7a0bbe62d6ebdb2a9567b56af77d7e8cbe7
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index e8b9bd7dd401..33b36061e557 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -36,7 +36,10 @@ buildNpmPackage (finalAttrs: {
 
   buildInputs = [ sqlite ];
 
-  npmInstallFlags = [ "--omit=dev" ];
+  npmInstallFlags = [
+    "--omit=dev"
+    "--omit=optional"
+  ];
   npmRebuildFlags = [ "--sqlite=${lib.getDev sqlite}" ];
   npmBuildScript = "build:server";
 
