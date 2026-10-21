From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] audiobookshelf: link against nixpkgs sqlite
Date: Wed, 21 Oct 2026 06:58:40 +0000
Message-ID: <576710.patch.2ee2f404039f@nixpkgs.nixlore.dev>
In-Reply-To: <576710@nixpkgs.nixlore.dev>
References: <576710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576710/commits/2ee2f404039f60294682cd5fbbd03e598a1094a3
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index fa0e36ad67bd..42059da13c2c 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -6,6 +6,7 @@
   nodejs_24,
   ffmpeg_8-headless,
   nunicode,
+  sqlite,
   typescript_5,
   jq,
   nixosTests,
@@ -33,8 +34,11 @@ buildNpmPackage (finalAttrs: {
     jq
   ];
 
-  npmBuildScript = "build:server";
+  buildInputs = [ sqlite ];
+
   npmInstallFlags = [ "--omit=dev" ];
+  npmRebuildFlags = [ "--sqlite=${lib.getDev sqlite}" ];
+  npmBuildScript = "build:server";
 
   makeWrapperArgs = [
     "--set"
