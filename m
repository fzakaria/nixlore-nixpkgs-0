From: "C0Florent" <C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-manual-7.3
Date: Sun, 25 Oct 2026 15:12:29 +0000
Message-ID: <577968.c6399348504@nixpkgs.nixlore.dev>
In-Reply-To: <577968@nixpkgs.nixlore.dev>
References: <577968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577968#issuecomment-6399348504
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm starting to think this is a mistake in the upstream script, the source clearly states it is meant to respect a default value of `"."` when the env variable isn't defined:
```
- srctree:        Location of the Kernel root directory (default: ".").
```
(https://github.com/torvalds/linux/blob/21a7f44fd0765fcc5194130b28767786eba1d1e7/tools/docs/sphinx-build-wrapper#L849)

And as pointed out by Frontear, they already have mechanisms in the script to properly handle this fallback, but there's just one instance where they directly access `os.environ["srctree"]` directly, which errors when the env variable isn't defined.

So if anything, having `linux-manual.overrideAttrs { env.srctree = "."; }` just sets the variable to its intended fallback, avoiding the implementation mistake in the script
