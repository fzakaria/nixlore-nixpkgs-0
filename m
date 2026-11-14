From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sat, 14 Nov 2026 23:29:52 +0000
Message-ID: <588386.rc4576189123@nixpkgs.nixlore.dev>
In-Reply-To: <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev> <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#discussion_r4576189123
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix

there's one thing i do notice that this double-`callPackage` behavior will break: `go.override` will become somewhat messier. before this change, you could do
```
$ nom-build -E 'let pkgs = import ./. {}; in pkgs.go.override { tzdata = pkgs.hello; }'
```
(…with some less artificial example) whereas after this pr, that is not something you can do directly, it'll fail to eval. is this a concern, or are we fine with breaking this? i think it important that we have *some* way to `.override` the go compiler when doing this. not sure what the best way to do this is, though…
