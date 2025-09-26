From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: unmute ldconfig
Date: Fri, 26 Sep 2025 21:13:01 +0000
Message-ID: <442783.c3340537765@nixpkgs.nixlore.dev>
In-Reply-To: <442783@nixpkgs.nixlore.dev>
References: <442783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442783#issuecomment-3340537765
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having trouble tracking what _actually_ was wrong with your configuration, @ju1m.

My machine is an `x86_64` with a manual hardening `boot.kernelParams = [ "ia32_emulation=0" ]`.
To resolve the issue I removed `ia32_emulation=0` from `boot.kernelParams`.
The problem I'm raising is that I was given no clue
that the IA32 emulation was the problem before I unmuted the `ldconfig` error (what this PR does):
> ldconfig: cannot execute binary file: Exec format error

I'm not using `steam-run-free` for Steam games specifically, but to (try to) run any program not (yet) in Nixpkgs.
I had no idea about https://github.com/NixOS/nixpkgs/issues/352717
I guess anyone with my problem will now at least find this PR and know how to solve it.
I think it's still bad to mute `stderr`, but I will not push hard for it.
Parsing `/proc/cmdline` and `/proc/config.gz` looks overkill, maybe just a message giving a hint in case `ldconfig` fails would be enough.
