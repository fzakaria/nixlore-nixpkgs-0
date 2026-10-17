From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pixelfed: use ffmpeg-headless
Date: Sat, 17 Oct 2026 17:56:19 +0000
Message-ID: <575341.patch.768075192686@nixpkgs.nixlore.dev>
In-Reply-To: <575341@nixpkgs.nixlore.dev>
References: <575341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575341/commits/768075192686c5ea9bef53eccd3956dfa13c56b5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pixelfed uses `ffmpeg` and `ffprobe` only to process the media that users
upload. `ffmpeg-headless` has the same codecs as `ffmpeg`. `ffmpeg` also
has `ffplay`, SDL, PulseAudio and VDPAU, which a server does not use.
Through SDL they also add PipeWire and avahi to the system closure.

The mastodon and peertube modules use `ffmpeg-headless` for the same
reason.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/services/web-apps/pixelfed.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 23a63607b8ec..4ab7c4992a2a 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -18,7 +18,7 @@ let
     optipng
     pngquant
     gifsicle
-    ffmpeg
+    ffmpeg-headless
   ];
   # Ensure PHP extensions: https://github.com/pixelfed/pixelfed/blob/dev/app/Console/Commands/Installer.php#L135-L147
   phpPackage = cfg.phpPackage.buildEnv {
