From: "aschoettler" <aschoettler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: fails when flake.nix is not at the root of a local git repo
Date: Wed, 29 Oct 2025 07:52:35 +0000
Message-ID: <436214.c3460239885@nixpkgs.nixlore.dev>
In-Reply-To: <436214@nixpkgs.nixlore.dev>
References: <436214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436214#issuecomment-3460239885
X-GitHub-Login: aschoettler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should be using something like `$PWD'?dir=foo/bar/baz'` as your flakeref, from the root of this repo clone. That goes for _all_ the commands.

Thanks for the quick response! I found that for the first code block, in the git repo root, the following will work, like you suggested.
```sh
nixos-rebuild --flake $PWD'?dir=foo/bar/baz#default' repl
nixos-option -F $PWD'?dir=foo/bar/baz#default' thing.value
nixos-option -F "${PWD}?dir=foo/bar/baz#default" thing.value # different quotes; also works
```

I'll admit I was surprised to find that even outside a git repo, where I expected `?dir=...` would be completely irrelevant, but its actually necessary to get `nixos-option` to work on this example flake.

For example `nixos-option -F "${PWD}?dir=foo/bar/baz#default" thing.value`.
