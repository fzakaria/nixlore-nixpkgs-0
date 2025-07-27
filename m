From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: patch to fix x86_64-darwin, rust 1.88
Date: Sun, 27 Jul 2025 06:22:46 +0000
Message-ID: <427427.c3124077182@nixpkgs.nixlore.dev>
In-Reply-To: <427427@nixpkgs.nixlore.dev>
References: <427427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427427#issuecomment-3124077182
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the commit bit to merge 😆 I am also on aarch64-darwin (not x86) but I can reproduce the bug and confirm the fix through Rosetta 2 (emulation). For genuine x86, I think it was tested in https://github.com/NixOS/nixpkgs/pull/427427#issuecomment-3109126030 and I can confirm that the recent package.nix changes do not affect the package outPath:

```console
$ git switch --detach c5d0a4c8097ef7045a73eb468540e8ddb539023f # tested by mirkolenz
$ nix eval --file . --option system x86_64-darwin hydra-check.outPath
"/nix/store/6xkf7q2hvwv1nap632spa8ar8m3w48gd-hydra-check-2.0.4"

$ git switch --detach 87f679dc0a945d8664ffa34bdda7b8147b7e2656 # current PR state
$ nix eval --file . --option system x86_64-darwin hydra-check.outPath
"/nix/store/6xkf7q2hvwv1nap632spa8ar8m3w48gd-hydra-check-2.0.4" # identical
```
