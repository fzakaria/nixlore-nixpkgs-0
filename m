From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: Unable to find ffmpeg install directory
Date: Mon, 12 Oct 2026 18:21:09 +0000
Message-ID: <573042.c6130080276@nixpkgs.nixlore.dev>
In-Reply-To: <573042@nixpkgs.nixlore.dev>
References: <573042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573042#issuecomment-6130080276
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like MuseScore Studio does not support FFmpeg v9 yet.

https://github.com/musescore/MuseScore/blob/3654226c2e99289916916953a98e585a3d3b315a/src/framework/media/internal/ffmpegutils.h#L51-L58

NixOS switched `ffmpeg` to be v9 by default [2 months ago](https://github.com/NixOS/nixpkgs/commit/2b893e55b8dad54e975d03d03a6eef4cc9b10435).

I think we can fix this easily with ~~either 1) a patch to `ffmpegutils.h` to add entries for FFmpeg v9 or 2)~~ change to `substituteInPlace` call to use `ffmpeg_8` instead.

Links to upstream issues and pull requests
- https://github.com/musescore/MuseScore/issues/34496
- https://github.com/musescore/muse_framework/pull/201

From the looks of it, Muse team is planning to support FFmpeg v9 in MuseScore Studio v5.
