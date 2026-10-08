From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Thu, 08 Oct 2026 07:38:35 +0000
Message-ID: <563623.c6055085394@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-6055085394
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Edit: thank you roblabla for explaining!)
I remembered that I already identified these reproducibility issues in [cd0db87](https://github.com/NixOS/nixpkgs/commit/cd0db87467707e46d87ffc0a47422d7a496d81c8).

They are also listed in this PR’s description:

> ### Fix reproducible issue:
>
> JavaHelp files	IDENTICAL & MERGED
> SoftwareModeling-src.zip	IDENTICAL
> SleighParser.java	IDENTICAL
> SleighParser.class	IDENTICAL
> PyGhidra sdist (pyghidra-3.1.0.tar.gz)	IDENTICAL
> Full Ghidra derivation	REPRODUCIBLE

However, that commit does not include the GnuDisassembler/binutils compatibility patch we added for the current build failure, so `gnudisassembler` still fails on affected systems.

The reproducibility-related files added in that commit are:

```text
0005-Reproducible-archive-timestamps.patch
0006-Reproducible-PyGhidra-sdist.patch
antlr-reproducible.nix
```

These are the changes that address the reproducibility issues discussed above and are not currently present in the latest version of the PR.
