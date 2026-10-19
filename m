From: "spwhitton" <spwhitton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld-wrapper.sh: Fix the fix for #454199 & add a fast path to symlink resolution
Date: Mon, 19 Oct 2026 09:59:08 +0000
Message-ID: <566486.c6264595462@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486#issuecomment-6264595462
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @spwhitton,
> 
> I've tested this against nixos-unstable, by patching only the ld-wrapper so everything else came from the cache (with LLM assistance):
> 
> * I've generated this regression test for `pkgs/test/cc-wrapper`: [568e7e3](https://github.com/NixOS/nixpkgs/commit/568e7e318ac59b6fcb925b8dafdd69def3e9d0a3). Feel free to cherry-pick it. It fails on the currently broken wrapper, and passes with your first commit.
> * `stdenv`, `hello` and the cc-wrapper test bootstrap fine from this branch on x86_64-linux.
> * I've rebuilt 25 leaf packages (emacs, python3, git, ffmpeg, postgresql, perlPackages.NetSSLeay, eid-mw, libgourou, and others) and compared RUNPATHs against the cached builds. Only Net-SSLeay changes: the same two entries, in a different order.
> * The fast path makes a link with 22 store `-L` directories 2.2× faster even on a local disk, with an identical RUNPATH.
> 
> One request: could the description say that `-L` symlinks outside the store that lead into the store now reach the rpath again? Since #472652 they were all dropped, so this is a behaviour change across the mass rebuild, even if the sample suggests it is rare in practice.

Thanks for this.  I've cherry-picked your patch and also edited a reference to #472652 into the first commit's message, and also the first post to the PR.
