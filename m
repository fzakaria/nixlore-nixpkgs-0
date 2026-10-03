From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-bin: enable ffmpeg in the wrapper
Date: Sat, 03 Oct 2026 08:48:30 +0000
Message-ID: <569712.patch.f39bf2760ebc@nixpkgs.nixlore.dev>
In-Reply-To: <569712@nixpkgs.nixlore.dev>
References: <569712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569712/commits/f39bf2760ebc09a6b8abc3bdf9f32ba88b9979c2
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shared Firefox wrapper adds FFmpeg only when the browser's passthru
sets withFFmpeg. thunderbird-bin omits it, so H.264 playback in its web
content is unsupported and every libavcodec lookup fails. Source-built
Thunderbird and firefox-bin already set the flag.

Enable it for thunderbird-bin and thunderbird-esr-bin through their
shared declaration. On Thunderbird 156.0, the H.264 canPlayType probe
changes from an empty string to "probably" and libavcodec.so.63 loads.
---
 .../networking/mailreaders/thunderbird-bin/default.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index ab490aa4cf5a..14ae59852379 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -104,6 +104,7 @@ let
       gtk3
       ;
     binaryName = "thunderbird";
+    withFFmpeg = true;
     withGSSAPI = true;
   };
 
