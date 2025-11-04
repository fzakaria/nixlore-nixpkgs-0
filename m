From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kmymoney
Date: Tue, 04 Nov 2025 15:38:03 +0000
Message-ID: <458492.c3486633239@nixpkgs.nixlore.dev>
In-Reply-To: <458492@nixpkgs.nixlore.dev>
References: <458492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458492#issuecomment-3486633239
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see whether 0244885 (the commit merging the changes from PR #456023 to fix #455948) in an anchestor of the commit 08dacfc visible in your "host os" version [above](https://github.com/NixOS/nixpkgs/issues/458492#:~:text=25.11.20251028.-,08dacfc):
```bash
git merge-base --is-ancestor 0244885 08dacfc && echo "is anchestor" || echo "isn't anchestor"
```
outputs `isn't anchestor`.

For comparion, let's check whether it's an anchestor of the branch tracking the nixos-unstable channel:
```bash
git merge-base --is-ancestor 0244885 origin/nixos-unstable && echo "is anchestor" || echo "isn't anchestor"
```
gives `is anchestor`.

@libewa, can you thus try whether you can still reproduce this after `nix flake update` in the affected flake (probably your system flake)?
