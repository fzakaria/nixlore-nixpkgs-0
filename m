From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] picard: 2.13.3 -> 3.0
Date: Mon, 05 Oct 2026 19:29:33 +0000
Message-ID: <570508.c6001561754@nixpkgs.nixlore.dev>
In-Reply-To: <570508@nixpkgs.nixlore.dev>
References: <570508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570508#issuecomment-6001561754
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big update! but found a few issues when testing on nixos x86: 

`fpcalc` is no longer on the wrapper's PATH, so AcoustID scanning break - `No such file or directory program='fpcalc'`

(I do not have a mac, but) `aarch64-darwin` `buildInputs` is only `qtbase`, lost `qtmultimedia` and `gstreamer`

Update script matches upstream pre-releases - adjust to `release-([0-9.]+)$`?

Should probably disable built in update check at build time with `PICARD_DISABLE_AUTOUPDATE`

Launching prints a warning to stderr because Qt Multimedia can't find libpipewire:
```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
```
Same as #493810, so not specific to this PR.
