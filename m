From: "Bakhtiyar Neyman" <bakhtiyarneyman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/frigate: use upstream grep command for LIBAVFORMAT_VERSION_MAJOR
Date: Thu, 19 Feb 2026 09:26:21 +0000
Message-ID: <492023.patch.f83cd5b0ac27@nixpkgs.nixlore.dev>
In-Reply-To: <492023@nixpkgs.nixlore.dev>
References: <492023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492023/commits/f83cd5b0ac2797f17757da91e97c4d974b8eafe6
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 nixos/modules/services/video/frigate.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 82795e50deef..517d2b3b7f53 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -704,9 +704,7 @@ in
         LIBAVFORMAT_VERSION_MAJOR = lib.strings.trim (
           builtins.readFile (
             pkgs.runCommandLocal "libavformat-major-version" { } ''
-              ${cfg.settings.ffmpeg.path}/bin/ffmpeg -version 2>&1 \
-                | sed -n 's/.*libavformat[[:space:]]*\([0-9]*\).*/\1/p' \
-                | head -1 > $out
+              ${cfg.settings.ffmpeg.path}/bin/ffmpeg -version | grep -Po "libavformat\W+\K\d+" > $out
             ''
           )
         );
