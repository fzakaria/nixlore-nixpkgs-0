From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/problems: add problems.removalTreewide for large-scale removals
Date: Wed, 02 Dec 2026 15:04:37 +0000
Message-ID: <596644.c7349672442@nixpkgs.nixlore.dev>
In-Reply-To: <596644@nixpkgs.nixlore.dev>
References: <596644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596644#issuecomment-7349672442
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmmmm wait. this doesn't work. we tried it with `gtk2` and eval passes fine, so we thought we were good. but that's not the case for other packages; adding `problems.removalTreewide.message` still causes eval to fail. we just pushed two commits, including an unserious commit to add this to `libgcrypt` to demonstrate this. we're honestly not sure why it works for `gtk2`? but eval passes after the gtk2 commit and not after the libgcrypt commit.

@infinisil this is why we originally hit the issue about disabling this failure globally. we wanted to add an exemption at https://github.com/NixOS/nixpkgs/blob/28c0e6925ea0306262ffba48a11f3587d21cd9ee/ci/eval/outpaths.nix#L45 to allow this in eval ci, but because you can't ignore all `removalTreewide`s like that, there's no way to do so. that was the roadblock in us making the original pr months ago.
