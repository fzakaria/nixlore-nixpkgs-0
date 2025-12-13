From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 20:08:47 +0000
Message-ID: <464475.c3649765507@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649765507
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fetchgitlab doesn't work any more

https://github.com/NixOS/nixpkgs/blob/bbf9be8f5037674db1a5875f6831f5d9f3570c7b/pkgs%2Fbuild-support%2Ffetchgitlab%2Fdefault.nix#L97 is now incorrect variable expansion, as `curlOpts` is a bash array when `__structuredAttrs` is enabled.

It should be:
```sh
curlOpts+=(--header @./private-token)
```

EDIT: same for https://github.com/NixOS/nixpkgs/blob/1191b26652487e51b9e1555ff19dbc5903670582/pkgs/build-support/fetchurl/default.nix#L342

which should be:
```sh
curlOpts+=(--netrc-file "$PWD"/netrc)
```
