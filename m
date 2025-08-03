From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] linux-manual: make kernel-doc.py and split-man.pl executable so patchShebangs doesn't skip them
Date: Sun, 03 Aug 2025 15:20:14 +0000
Message-ID: <430657.r3082212394@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657#pullrequestreview-3082212394
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is some nasty behaviour of `patchShebangs`. It may make sense to skip non‐executable files when recursively patching a directory tree, but perhaps less so for individual files explicitly provided on the command line.

I am surprised that nobody noticed before, but perhaps it’s rare for build environments to lack `/usr/bin/env`.

I think that your PR is acceptable as is, but using a list would avoid repetition and make it easier to expand in the future.
