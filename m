From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: patch more hardcoded ffmpeg
Date: Sat, 14 Nov 2026 01:04:42 +0000
Message-ID: <577439.r5900255041@nixpkgs.nixlore.dev>
In-Reply-To: <577439@nixpkgs.nixlore.dev>
References: <577439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577439#pullrequestreview-5900255041
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `frigate` `0.18.2` on `x86_64-linux` (`master` `8e530ebcbed9`):
- Patch applies cleanly alongside `pr23641.patch` and removes all remaining `/usr/lib/ffmpeg` and `FFPROBE_PATH` references under `frigate/`.
- Confirmed `ffmpeg-headless` (`9.0.2`) enables the `libwebp` encoder (`ffmpeg -encoders` -> `V....D libwebp`) that upstream had hardcoded `/usr/lib/ffmpeg/8.0/bin/ffmpeg` for in `frigate/record/export.py`.
- `pytestCheckPhase` passed (`1027 passed, 6 skipped, 5 deselected`).

Minor nit: `pkgs/by-name/fr/frigate/ffmpeg.patch` introduces trailing whitespace on 26 context lines (`git apply` warns).

Reviewed-by: kleinbem <kleinbem@users.noreply.github.com>
