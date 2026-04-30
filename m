From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: forgejo
Date: Thu, 30 Apr 2026 18:55:08 +0000
Message-ID: <512239.c4355365674@nixpkgs.nixlore.dev>
In-Reply-To: <512239@nixpkgs.nixlore.dev>
References: <512239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512239#issuecomment-4355365674
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #514734 and #514782 have so far only reached their corresponding `-small` channel variant, not the full non-small channel, I assume you must be running either `nixos-unstable-small` or `nixos-25.11-small`. In which case, this is just how the channels work.

`-small` is fast-moving, with just a few things guaranteed to be build (cached) and tested, while non-small tries to essentially build and test the entire world. That's why non-small is drastically slower to advance. Oftentimes, there is overlap. Meaning you tend to have a very high hit ratio on `-small`, despite non-small not having advanced yet.

See https://wiki.nixos.org/wiki/Channel_branches for more information on this.
