From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anki-mac-helper: fix build and add update script
Date: Sat, 07 Nov 2026 02:25:34 +0000
Message-ID: <584031.c6700993233@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031#issuecomment-6700993233
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, they don't _have_ to match; I was just thinking about version bumps for Anki accidentally breaking Darwin.

Since this package inherits its `src` from the `anki` package, an Anki version bump could also by chance bump the version of the Darwin helper. If the Anki version bump PR then isn't tested on macOS, it's possible to merge a version bump that doesn't update the helper package, which will then fail to build due to the mismatch between the `version` field and the pyproject version.

It would be fine to instead drop the version hook and just copying the upstream version (e.g. `0.1.1` right now), if that's preferred to maintain parity with upstream
