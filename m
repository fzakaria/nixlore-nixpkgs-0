From: "vlasp" <vlasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jellyfin-ffmpeg: backport display matrix preservation fix
Date: Thu, 03 Dec 2026 14:02:05 +0000
Message-ID: <597067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597067
X-GitHub-Login: vlasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jellyfin-ffmpeg 8.x drops the display matrix (rotation metadata) when decoding with `-noautorotate`, so rotated phone videos come out sideways. This affects Immich's hardware-decode transcoding for VA-API and QSV (immich-app/immich#33049, jellyfin/jellyfin-ffmpeg#805). Upstream fixed it in jellyfin/jellyfin-ffmpeg#806 (backporting FFmpeg commits 631ac6d and 79d5bd6), but it isn't in a release yet. This applies that patch until the next version bump.

**Tested** on x86_64-linux (Intel UHD 630, VA-API) with an iPhone video stored at 1232×656 with −90° rotation, using `-hwaccel vaapi -noautorotate … scale_vaapi … h264_vaapi`:
- before: output 1352×720 with **no** rotation, so it plays sideways
- after: output 1352×720 with **−90°** rotation, so it plays upright

Backport to release-26.11 requested, since Immich users on 26.11 are affected.

## Things done
- Built on platform: x86_64-linux (against nixos-26.11; this package is identical on master)
- Tested the patched ffmpeg with Immich's VA-API hardware-decode command line (above)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597067
base-commit: 60b0e9b47256a75be59276a980d97f222abafe73
