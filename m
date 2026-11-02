From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Mon, 02 Nov 2026 06:52:37 +0000
Message-ID: <580322.c6571026153@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322#issuecomment-6571026153
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the reason ffmpeg 9.0.1 works with nvidia driver version 595.112.07 on nix is that nix seems to build ffmpeg with nv-codec-headers 12.1 (from 2023), even though ffmpeg itself added support for 13.1 in that release and other distros updated to nv-codec-headers 13.1 (which requires nvidia driver version 610).

Ffmpeg unfortunately doesn't have any api to query nvenc capabilities or to query which version of the nvenc sdk it was built against (as far as I know), the only way to check is to actually start encoding and then look for capabilities or for failure afterwards, which is slow and causes temporary stutter on many systems just for a lookup.
GPU Screen Recorder cant know which version of the nvenc sdk ffmpeg was built against for that reason so to be safe it assumes that the nvenc sdk version ffmpeg was built with is the latest one that the ffmpeg version supports (which is the normal case) and gpu screen recorder instead queries the gpus encoding capabilities through the nvenc sdk.

Since nix builds ffmpeg against an old nv-codec-headers it also lacks functionality such as encoding with hdr in hevc/av1 (lacks hdr output metadata), from what I can see.

This is an unfortunate design issue in ffmpeg.

GPU Screen Recorder therefore prefers to be built with `-Dffmpeg_static=true` which comes with a patch to use new nvenc sdk api while supporting old nvidia gpus (down to the first generation nvidia nvenc gpus, which nv-codec-headers 12.1 that nix uses doesn't support either), so it supports old nvidia gpus and also the latest features on newer nvidia gpus. Unfortunately it seems like ffmpeg devs are not interested in such a patch.
The flatpak version and AppImage version of gpu screen recorder is built with this option.
