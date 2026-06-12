From: "samhatter" <samhatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-desktop: disabling bundled gmmlib
Date: Fri, 12 Jun 2026 23:18:34 +0000
Message-ID: <528535.c4696374753@nixpkgs.nixlore.dev>
In-Reply-To: <528535@nixpkgs.nixlore.dev>
References: <528535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528535#issuecomment-4696374753
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thank you for taking the time to look at my PR. I have collected logs from a number of devices and have some interesting findings. For my testing I will compare my t480 with an i7-8650U and my p14s gen 4 with a i7-1360P.

| Device | Build | Intel Media Driver | hwdec | 
| --- | --- | --- | --- |
| p14s | mybuild | iHD | vaapi-copy |
| p14s | nixpkgs | none loaded | software-decode |
| t480 | mybuild | iHD | vaapi-copy |
| t480 | nixpkgs | i965 | vaapi-copy |

*table above was populated with info from mpv logs (can be enabled in `~/.local/share/plex/mpv.conf`)

From all my testing it does appear that my PR is sucessful in enabling the more modern iHD driver which required a newer gmmlib than what plex provided. This allows my more modern device, which is incompatible with the fallback i965 driver to use hardware decoding. However, I *never* see vaapi direct hwdec in my mpv logs on any combination of legacy/modern hardware and drivers. This is notable because vaapi-copy causes significant stuttering. I can confirm this outside of plex by playing the same video with `mpv --hwdec=vaapi-copy`. With this being the case it is preferable to disable hardware decoding on devices that are powerful enough to do software decoding because it reduces stutter at the cost of cpu load.

```
[nix-shell:~/repos/nixpkgs]$ mpv --hwdec=vaapi-copy  '/home/samantha/sftpgo/media/movies/Star Trek VI The Undiscovered Country (1991)/Star.Trek.VI.The.Undiscovered.Country.1991.4K.HDR.DV.2160p.BDRemux Ita Eng x265-NAHOM.mkv'
[mkv] Dolby Vision enhancement-layer playback is not supported.
● Video  --vid=1              (hevc 3840x2160 23.976 fps) [default]
○ Image  --vid=2              'poster.jpg' (mjpeg)
○ Audio  --aid=1  --alang=en  (truehd 8ch 48000 Hz)
○ Audio  --aid=2  --alang=en  (ac3 6ch 48000 Hz)
○ Audio  --aid=3  --alang=en  'Commentary by Director Nicholas Meyer & Screenwriter Denny Martin Flinn' (ac3 2ch 48000 Hz)
● Audio  --aid=4  --alang=it  (ac3 6ch 48000 Hz) [default]
○ Subs   --sid=1  --slang=en  'forced' (hdmv_pgs_subtitle) [forced]
○ Subs   --sid=2  --slang=en  (hdmv_pgs_subtitle)
○ Subs   --sid=3  --slang=en  'SDH' (hdmv_pgs_subtitle) [hearing-impaired]
● Subs   --sid=4  --slang=it  'Forced' (subrip) [default forced]
○ Subs   --sid=5  --slang=it  (subrip)
[vo/gpu-next/libplacebo] Spent 1165.336 ms creating vulkan device (slow!)
Using hardware decoding (vaapi-copy).
AO: [pipewire] 48000Hz 5.1(side) 6ch floatp
VO: [gpu-next] 3840x2160 p010

Audio/Video desynchronisation detected! Possible reasons include too slow
hardware, temporary CPU spikes, broken drivers, and broken files. Audio
position will not match to the video (see A-V status field).
Consider trying `--profile=fast` and/or `--hwdec=auto` as they may help.

AV: 00:00:08 / 01:49:57 (0%) A-V:  0.753 Dropped: 130 Cache: 41s/150MB
Exiting... (Quit)
```

This situation makes me wonder about your setup and why things appeared to be working for you pre-patch. Can you enable your mpv logs to determine whether or not you are using iHD or i965 driver (or none, which could make sense if you aren't seeing stuttering) and if you are getting software decoding, vaapi-copy, or vaapi direct hwdec.
