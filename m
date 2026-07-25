From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart_0_16: segfaults since last staging merge
Date: Sat, 25 Jul 2026 19:49:41 +0000
Message-ID: <545218.c5080322488@nixpkgs.nixlore.dev>
In-Reply-To: <545218@nixpkgs.nixlore.dev>
References: <545218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545218#issuecomment-5080322488
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But does not appear to be same issue you experienced

It is the same issue, segfaults in the same place, just that backtrace is slightly different probably because you run it in the recovery mode and I didn't or something.

Try this:

nix build n#mimalloc
STALWART_RECOVERY_ADMIN=admin:admin LD_PRELOAD=$PWD/result/lib/libmimalloc.so.3 stalwart -c config.json

It should then launch without segfault.
