From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.4.0-devel3 -> 0.4.0-devel3-unstable-2026-03-10
Date: Fri, 12 Jun 2026 03:09:58 +0000
Message-ID: <521218.c4686973408@nixpkgs.nixlore.dev>
In-Reply-To: <521218@nixpkgs.nixlore.dev>
References: <521218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4686973408
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, @sharpchen. I think you are using WSL.

The new snapshot includes upstream workarounds for WSL bugs where `/run/user/*` and `/tmp` can become unusable even mid-session ([fb826ab], [fcbf1ed]), so on WSL ble.sh now skips both and falls back to a `run/` directory under its installation base, which is read-only in the Nix store, hence the mkdir error. ble.sh then ends up in `~/.cache/blesh/run` anyway, so the error is harmless noise.

I've already written a patch for the follow-up PR that makes the in-store fallback return early, which silences this.

[fb826ab]: https://github.com/akinomyoga/ble.sh/commit/fb826ab69cac884619daa8d6dca3c2fca35e574b
[fcbf1ed]: https://github.com/akinomyoga/ble.sh/commit/fcbf1ed0e417433d0e56cf90cad111852115dbe2
