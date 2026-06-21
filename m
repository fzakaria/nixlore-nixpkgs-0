From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] set default zonedir to match fhs
Date: Sun, 21 Jun 2026 15:12:31 +0000
Message-ID: <491193.r4539875168@nixpkgs.nixlore.dev>
In-Reply-To: <491193@nixpkgs.nixlore.dev>
References: <491193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491193#pullrequestreview-4539875168
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Maintainer of `pkgs.glibc` here.

Apologies for not getting to this earlier. I haven't tested the change yet, but I'm positive on the overall idea.

A few notes about the alternatives:

> Set TZDIR on non-NixOS

I guess this proved to be insufficient. Also, we're explicitly looking into `/usr` already for locale archives.

> Include a copy of tzdata in glibc

I agree with your assessment that this doesn't seem like a robust choice.

> Create a /nix/var/tzdata or similar

I guess this is the least likely one anyways, given we'd need to convince multiple Nix implementations by now and that strong coupling to nixpkgs seems wrong anyways.

---

One small change request. I have yet to test this to make sure the current implementation doesn't have weird side-effects, but looking good generally 👍
