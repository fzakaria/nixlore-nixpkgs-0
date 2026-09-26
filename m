From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-info: Takes over several minutes to run
Date: Sat, 26 Sep 2026 14:00:59 +0000
Message-ID: <567087.c5846867633@nixpkgs.nixlore.dev>
In-Reply-To: <567087@nixpkgs.nixlore.dev>
References: <567087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567087#issuecomment-5846867633
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce the issue on my machine, but I had a quick look at the [source code](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/nix/info/info.sh) of `nix-info`. It does a few small test builds that [embed the current time](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/nix/info/multiuser.nix), so they are forced to rebuild every time.
> 
> Interestingly, substituters are not disabled, so Nix first queries the configured caches for the build output (this might be a bug?). Since the output path changes every time, it shouldn't be in the cache anyway.
> 
> There might be something funny going on with your network, causing Nix to time out when contacting one of the caches before falling back to a local build.
> 
> I was able to reproduce similar behavior with a custom substituter that just hangs and never responds.

Thank you for the tip about it running a Nix build! `nix-info --debug` showed the real reason:

> cannot build on 'ssh://[omitted]@[omitted]': error: failed to start SSH connection to '[omitted]': ssh: connect to host strong port 22: Connection timed out

The fix is to [change the SSH timeout](https://gitlab.com/engmark/root/-/merge_requests/1370/diffs).
