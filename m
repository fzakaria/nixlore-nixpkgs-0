From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn-appetit: 0.11.0 -> 0.12.0
Date: Tue, 12 May 2026 06:55:37 +0000
Message-ID: <518483.c4428055029@nixpkgs.nixlore.dev>
In-Reply-To: <518483@nixpkgs.nixlore.dev>
References: <518483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518483#issuecomment-4428055029
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it still works. Audio playback appears more sluggish to me. They changed to spawn an extra http server for the audio files on Linux (as did en-croissant), as only NixOS ships the necessary Webkit GStreamer plugin for `asset://` playback. Upstream tauri still did not get around to merge that. Now I get GStreamer warnings (if run with `GST_DEBUG=2`) for failure to remove every temporary sound file location. They seem to be cleaned up correctly, though.
```
0:01:09.064144156 1736304 0x5f3baeaf4f30 WARN          downloadbuffer gstdownloadbuffer.c:973:gst_download_buffer_close_temp_location_file:<downloadbuffer65> Failed to remove temporary file /var/tmp/WebKit-Media-IRCFP3: No such file or directory
```
