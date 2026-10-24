From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: patch more hardcoded ffmpeg
Date: Sat, 24 Oct 2026 12:56:46 +0000
Message-ID: <577439.c6384483007@nixpkgs.nixlore.dev>
In-Reply-To: <577439@nixpkgs.nixlore.dev>
References: <577439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577439#issuecomment-6384483007
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not quite sure how to pass config to here yet.

Turns out `get_keyframe_before` is only called from handlers inside `api/media.py` where we can access the `FfmpegConfig` via the `Request`. However, the patch got big since the signature of every handler using the `vod_ts` needs to be updated.
