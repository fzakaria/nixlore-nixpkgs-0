From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 27 Oct 2026 09:44:35 +0000
Message-ID: <535735.c6438585208@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-6438585208
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just worth noting that LD_AUDIT has the same caveats as LD_PRELOAD, could cause breakages because of the glibc version mismatch (extremely typical, that https://github.com/blitz/nix-ld-cache-lookup plugin mentions it in the readme).

Yes, but this is fixable by building a freestanding shared library (as the README also says). It just takes a bit of time that I unfortunately didn't have when writing it.

> and will be ignored by suid executables, and as such isn't really viable to be the default.

suid binaries are very rare and I'm curious where their startup speed is relevant to system performance.

I think ignoring this performance optimization for suid binaries can be seen as a good thing!
