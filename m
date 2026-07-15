From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfixtools: pcre -> pcre2
Date: Wed, 15 Jul 2026 08:27:52 +0000
Message-ID: <532824.c4978500220@nixpkgs.nixlore.dev>
In-Reply-To: <532824@nixpkgs.nixlore.dev>
References: <532824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532824#issuecomment-4978500220
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit into the spf test it seems that there is some lib collision between 
libev.so.4 => /nix/store/2hgrlmw9zk1kwlmdvszxccmq8j49ajac-libev-4.33/lib/libev.so.4 (0x00007ffff7ca3000) and libevent-2.1.so.7 => /nix/store/fbsplavcyrgy4xxd03z7ws6ijvns2p7c-libevent-2.1.12/lib/libevent-2.1.so.7 (0x00007ffff79a8000) 

If you run it with libevent first it seem to do the trick:
LD_PRELOAD="/nix/store/fbsplavcyrgy4xxd03z7ws6ijvns2p7c-libevent-2.1.12/lib/libevent-2.1.so.7" ./tests/tst-spf

I ran out of time to look why still most of the tests fail and it would be some work to replace libev with libevent i think.

What i would fix is this warning here: `WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}.` in the patch phase.
