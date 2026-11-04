From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: move helper scripts to a separate output
Date: Wed, 04 Nov 2026 14:33:04 +0000
Message-ID: <578268.c6633343234@nixpkgs.nixlore.dev>
In-Reply-To: <578268@nixpkgs.nixlore.dev>
References: <578268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578268#issuecomment-6633343234
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Salut @GaetanLepage!

Two thing about the split (maybe I'm mistaken): 

- [misc_bindir](https://github.com/samtools/bcftools/blob/develop/Makefile#L61) is a variable. If a future release installs a helper script somewhere else, I think`out` gets an interpreter path back and the closure grows with a passing build. 
  - This could avoid that I guess: `outputChecks.out.disallowedRequisites = [ perl python3 ];`
    https://nix.dev/manual/nix/2.19/language/advanced-attributes#adv-attr-disallowedRequisites


- Two helper scripts call bcftools binary directly
	- [run-roh.pl
](https://github.com/samtools/bcftools/blob/develop/misc/run-roh.pl#L240)
	- [roh-viz](https://github.com/samtools/bcftools/blob/develop/misc/roh-viz#L186)

	After the move to bcftools.scripts I think wrapProgram is needed for both PATH


Maybe completely out of this scope

 - [plot-vcfstats](https://github.com/samtools/bcftools/blob/develop/misc/plot-vcfstats#L29) requires matplotlib and latex as depedencies

What do you think?
