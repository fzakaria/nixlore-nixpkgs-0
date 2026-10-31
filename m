From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utpm: 0.3.0 -> 0.4.1
Date: Sat, 31 Oct 2026 00:21:23 +0000
Message-ID: <577597.c6536409267@nixpkgs.nixlore.dev>
In-Reply-To: <577597@nixpkgs.nixlore.dev>
References: <577597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577597#issuecomment-6536409267
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I found the probable cause of the build failure, and the reason the current package just doesn't work for me:
> 
> ```
> ❯ utpm
> fish: Job 1, 'utpm' terminated by signal SIGILL (Illegal instruction)
> ```
> 
> https://github.com/typst-community/utpm/blob/main/.cargo/config.toml
> 
> Upstream currently forces `target-cpu=native` for most architectures, and `ring` has problems with this: [briansmith/ring#2528](https://github.com/briansmith/ring/discussions/2528)
> 
> Should I try to see whether upstream is interested in removing it, or should/could we just patch it out, e.g. as in
> 
> https://github.com/NixOS/nixpkgs/blob/84f6222bf72c0c28fb0a8ffa7c4505572b077c3f/pkgs/by-name/mi/mistral-rs/no-native-cpu.patch#L7
> ?

We can delete .cargo/config.toml in post patch as a workaround, and yes we should make upstream aware of the problem.
