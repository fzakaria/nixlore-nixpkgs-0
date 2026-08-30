From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: v0.0-4023-gc1271a00 -> v0.0-4148-g1ea007ec
Date: Sun, 30 Aug 2026 07:24:52 +0000
Message-ID: <555932.c5467375444@nixpkgs.nixlore.dev>
In-Reply-To: <555932@nixpkgs.nixlore.dev>
References: <555932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555932#issuecomment-5467375444
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already hat mentioned it, see right before your comment, there is the mention to #557719

I suspect what happens is, that since you didn't change the hash, the compilation system was figuring that it has already seen it with that paricular hash and went from there, not actually getting the new code. It just recompiled with the new compiled-in constants claiming to be a particular git version.

When changing things, I usually modify all existing hashes slightly that they are definitely not cached, then run, an nix will then point out the hash mismatches and tell the correct one.
