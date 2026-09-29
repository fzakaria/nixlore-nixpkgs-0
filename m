From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Tue, 29 Sep 2026 11:25:53 +0000
Message-ID: <558714.c5889294208@nixpkgs.nixlore.dev>
In-Reply-To: <558714@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#issuecomment-5889294208
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't know how I missed these but fixed now:
- timeout not working (added force-kill if vlc does not stop after timeout)
- disabled plugin rescanning for the transcoding test, so vlc can't hide a broken cache

Added these:
- changed testing video output to yuv4mpeg2 and validate it with ffmpeg
- require two complete transcoded frames and at least 2 playback frames, which now allows redraws but still rejects missing/partial frames
- require at least 1s of audio
