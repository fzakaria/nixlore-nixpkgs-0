From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] splayer-next: 1.1.0 -> 1.2.0, use bundled ffmpeg, add missing system lib
Date: Sat, 07 Nov 2026 11:37:40 +0000
Message-ID: <578621.c6706383977@nixpkgs.nixlore.dev>
In-Reply-To: <578621@nixpkgs.nixlore.dev>
References: <578621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578621#issuecomment-6706383977
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This shouldn't be bundling FFmpeg. It should use the system one instead, like it does for aws-lc.

@EpicEric I disagree. Electron ships its own FFmpeg, whose symbols will take precedence over those from the system FFmpeg. There are essentially three options:

1. Use the FFmpeg bundled with the crate and link it statically. This has the lowest overhead.
2. Use an `LD_PRELOAD` hack. However, this would also override Electron's FFmpeg symbols, potentially causing problems for Electron itself.
3. Dynamically link against the system FFmpeg. This doesn't actually work as intended, because Electron's FFmpeg symbols are already present and will take precedence, resulting in missing support for some audio formats.

If we can find a way to make the third option work correctly, I would reconsider.
