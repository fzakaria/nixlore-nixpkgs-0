From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py7zr: 1.1.3 -> 1.1.4
Date: Thu, 10 Dec 2026 22:43:27 +0000
Message-ID: <573591.r6289652453@nixpkgs.nixlore.dev>
In-Reply-To: <573591@nixpkgs.nixlore.dev>
References: <573591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573591#pullrequestreview-6289652453
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The failures from `nixpkgs-review` on `aarch64-darwin` are due to a `fetchFromGitHub` hash mismatch on `python3Packages.py7zr` (`1.1.4`):

```text
error: hash mismatch in fixed-output derivation '/nix/store/sfwb94x91ag3d5lkpnc4rzc3hl17hgns-source.drv':
         specified: sha256-ulyGUekaYhdMv4EucedYUcZ6Z7+BtJyQ5EHRzSO4n5Q=
            got:    sha256-oQqEXV7ArxGqk0Vez44kXoTMSZ0xoW1rhLw2zcRfxCs=
```

Upstream's `v1.1.4` release was finalized/published/updated (`2026-10-13T15:14:18Z`) after the bot commit (`12:36:25Z`), so fresh fetches now produce `sha256-oQqEXV7ArxGqk0Vez44kXoTMSZ0xoW1rhLw2zcRfxCs=`.

Updating `hash` in `pkgs/development/python-modules/py7zr/default.nix` to:

```nix
hash = "sha256-oQqEXV7ArxGqk0Vez44kXoTMSZ0xoW1rhLw2zcRfxCs=";
```

resolves the build failure on `aarch64-darwin` (tested locally on my machine). I don't think I can update this PR myself, so can someone with commit rights do that?
