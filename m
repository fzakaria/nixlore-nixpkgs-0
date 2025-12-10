From: "Tim Van Baak" <tim.vanbaak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] szurubooru: wrap szuru-admin with the required ffmpeg version
Date: Wed, 10 Dec 2025 07:09:04 +0000
Message-ID: <469517.patch.82fffb56eb7a@nixpkgs.nixlore.dev>
In-Reply-To: <469517@nixpkgs.nixlore.dev>
References: <469517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469517/commits/82fffb56eb7a37cb2b5398970b78026de4b4afa5
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/szurubooru/server.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
index 594ef1d04859..3c8307eb6c68 100644
--- a/pkgs/servers/web-apps/szurubooru/server.nix
+++ b/pkgs/servers/web-apps/szurubooru/server.nix
@@ -5,6 +5,7 @@
   nixosTests,
   fetchPypi,
   python3,
+  ffmpeg_4-full,
 }:
 
 let
@@ -68,6 +69,10 @@ python.pkgs.buildPythonApplication {
     yt-dlp
   ];
 
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ ffmpeg_4-full ]}"
+  ];
+
   postInstall = ''
     mkdir $out/bin
     install -m0755 $src/szuru-admin $out/bin/szuru-admin
