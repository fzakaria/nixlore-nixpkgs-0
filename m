From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Thu, 09 Apr 2026 18:00:00 +0000
Message-ID: <507531.c4216371122@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4216371122
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cache.nixos.org is also serving a broken binary package currently:

```bash
# Resolve the fish output path from current nixpkgs-25.11-darwin
$ fish=$(nix eval --raw 'github:nixos/nixpkgs/nixpkgs-25.11-darwin#fish.outPath')
$ echo "$fish"
/nix/store/gngn7y9mn510mf1hkmr0l69qbpvxfbfh-fish-4.2.1

# Download that binary from cache.nixos.org and verify its code signature
$ nix store cat --store https://cache.nixos.org "$fish/bin/fish" > /tmp/fish-from-cache
$ chmod +x /tmp/fish-from-cache
$ codesign --verify /tmp/fish-from-cache
/tmp/fish-from-cache: invalid signature (code or signature have been modified)
```
