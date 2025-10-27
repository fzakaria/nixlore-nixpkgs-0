From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent: use free torrent file for tests
Date: Mon, 27 Oct 2025 17:36:29 +0000
Message-ID: <432091.c3452533702@nixpkgs.nixlore.dev>
In-Reply-To: <432091@nixpkgs.nixlore.dev>
References: <432091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432091#issuecomment-3452533702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea here wasn't that everyone can now stream sintel from cache.nixos.org now, right?

```
❯ nix-build nixos/release-combined.nix -A nixpkgs.tests.fetchtorrent.http-link.x86_64-linux
Finished at 18:36:45 after 1s
/nix/store/448d8c6k36503n0nxf9p5wrlnqy0mfy5-source-salted-08fc87n26cx6
master on  master [$] 
❯ mpv result/Sintel.mp4 
[lavf] Using subtitle charset: WINDOWS-1250
[lavf] Using subtitle charset: ISO-8859-1
● Video  --vid=1               (h264 1024x436 24 fps) [default]
● Audio  --aid=1  --alang=eng  (aac 6ch 48000 Hz 441 kbps) [default]
○ Subs   --sid=1  --slang=de   'de.srt' (subrip) [external]
● Subs   --sid=2  --slang=en   'en.srt' (subrip) [external]
○ Subs   --sid=3  --slang=es   'es.srt' (subrip) [external]
○ Subs   --sid=4  --slang=fr   'fr.srt' (subrip) [external]
○ Subs   --sid=5  --slang=it   'it.srt' (subrip) [external]
○ Subs   --sid=6  --slang=nl   'nl.srt' (subrip) [external]
○ Subs   --sid=7  --slang=pl   'pl.srt' (subrip) [external]
○ Subs   --sid=8  --slang=pt   'pt.srt' (subrip) [external]
○ Subs   --sid=9  --slang=ru   'ru.srt' (subrip) [external]
File tags:
 Description: Sintel open movie project
 Title: Sintel
Using hardware decoding (vaapi).
AO: [pipewire] 48000Hz 5.1 6ch floatp
VO: [gpu-next] 1024x436 vaapi[nv12]
AV: 00:00:00 / 00:14:48 (0%) A-V: -0.006
```

Because now that this is free we are building it and pushing it into the cache. https://hydra.nixos.org/eval/1819642?filter=fetchtorrent
