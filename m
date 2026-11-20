From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whisparr_2: use openur-ffmpeg
Date: Fri, 20 Nov 2026 20:27:18 +0000
Message-ID: <590985.patch.4d31e7a6e955@nixpkgs.nixlore.dev>
In-Reply-To: <590985@nixpkgs.nixlore.dev>
References: <590985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590985/commits/4d31e7a6e955ced92ef5243f4f8e89d3fcef164d
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr_2/package.nix b/pkgs/by-name/wh/whisparr_2/package.nix
index d9b177ccc24a..3c7bcbabf9b8 100644
--- a/pkgs/by-name/wh/whisparr_2/package.nix
+++ b/pkgs/by-name/wh/whisparr_2/package.nix
@@ -3,11 +3,11 @@
   dotnetCorePackages,
   fetchFromGitHub,
   fetchYarnDeps,
-  ffmpeg-headless,
   lib,
   nix-update-script,
   nixosTests,
   nodejs-slim_24,
+  openur-ffmpeg,
   sqlite,
   stdenvNoCC,
   writeText,
@@ -16,7 +16,7 @@
 }:
 let
   inherit (stdenvNoCC.hostPlatform.extensions) sharedLibrary;
-  ffprobe = lib.getExe' ffmpeg-headless "ffprobe";
+  ffprobe = lib.getExe' openur-ffmpeg "ffprobe";
   libsqlite3 = "${lib.getLib sqlite}/lib/libsqlite3${sharedLibrary}";
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
 in
