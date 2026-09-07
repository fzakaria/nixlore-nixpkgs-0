From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.idea: overriding vmopts no longer works
Date: Mon, 07 Sep 2026 17:27:49 +0000
Message-ID: <560819.c5573944816@nixpkgs.nixlore.dev>
In-Reply-To: <560819@nixpkgs.nixlore.dev>
References: <560819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560819#issuecomment-5573944816
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly very surprised that even worked, and am kinda confused how.

The intended way to set this was (and currently still is) `nixpkgs.config.jetbrains.vmopts`. So this currently works:

```sh
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --expr 'with import ./. { config.jetbrains.vmopts = "-Dfoo"; }; jetbrains.idea'
…
$ grep IDEA_VM_OPTIONS result/bin/idea
export IDEA_VM_OPTIONS=${IDEA_VM_OPTIONS-'/nix/store/pykyirqmkllf1v6idakp2hhr47kgfjjl-idea64.vmoptions'}
```

I think doing it like you are trying to do *is* better, we shouldn't use `config` for something like this, I wanted to eventually refactor it to allow overriding exactly like you used it.

I haven't really changed anything about how `vmopts` is passed down (from what I can tell).

@MattSturgeon Do you have an idea?
