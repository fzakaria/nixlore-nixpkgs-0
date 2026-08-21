From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] szurubooru: bump ffmpeg dependency
Date: Fri, 21 Aug 2026 07:03:16 +0000
Message-ID: <554949.patch.fc82308184d0@nixpkgs.nixlore.dev>
In-Reply-To: <554949@nixpkgs.nixlore.dev>
References: <554949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554949/commits/fc82308184d0577bf2b2b2e6b4af6287ff5669b0
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/szurubooru.nix | 2 +-
 pkgs/servers/web-apps/szurubooru/server.nix    | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
index d7c8926536c2..f69b7e3fc1f7 100644
--- a/nixos/modules/services/web-apps/szurubooru.nix
+++ b/nixos/modules/services/web-apps/szurubooru.nix
@@ -288,7 +288,7 @@ in
         wants = [ "network-online.target" ];
 
         path = with pkgs; [
-          ffmpeg_4-full
+          ffmpeg-full
         ];
 
         script = ''
diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
index a2309f694e85..00f679e5899e 100644
--- a/pkgs/servers/web-apps/szurubooru/server.nix
+++ b/pkgs/servers/web-apps/szurubooru/server.nix
@@ -5,7 +5,7 @@
   nixosTests,
   fetchPypi,
   python3,
-  ffmpeg_4-full,
+  ffmpeg-full,
   szurubooru,
 }:
 
@@ -61,7 +61,7 @@ python.pkgs.buildPythonApplication {
   ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ ffmpeg_4-full ]}"
+    "--prefix PATH : ${lib.makeBinPath [ ffmpeg-full ]}"
   ];
 
   postInstall = ''
