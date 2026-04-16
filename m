From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: add withGrammars selector and make helix-unwrapped an alias
Date: Thu, 16 Apr 2026 05:11:12 +0000
Message-ID: <510335.rc3090895662@nixpkgs.nixlore.dev>
In-Reply-To: <510335.patch.e3cb2170e153@nixpkgs.nixlore.dev>
References: <510335@nixpkgs.nixlore.dev> <510335.patch.e3cb2170e153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510335#discussion_r3090895662
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
> @@ -1,91 +1,3 @@
> [...]
> -        aciceri
> -        danth
> -        yusdacra
> -      ];
> -    };
> -  }
> -)
> +(helix.withGrammars (_: [ ])).overrideAttrs { strictDeps = true; }

```
nix-repl> :b helix.helix-unwrapped

This derivation produced the following outputs:
  doc -> /nix/store/cxznifs532qzik2wr5inkq3fsf0fb94n-helix-unwrapped-25.07.1-doc
  out -> /nix/store/2cai6wxsfpaqa1zkhxfzppw6y3vhyq32-helix-unwrapped-25.07.1

nix-repl> :b helix-unwrapped       
error: builder for '/nix/store/bdbci5phciwv58lfxx5krg98byijbnsy-helix-grammars.drv' failed to produce output path for output 'out' at "/nix/store/bdbci5phciwv58lfxx5krg98byijbnsy-helix-grammars.drv.chroot/root/nix/store/8r58acgcmggzp3ijvwchj08s5inld3na-helix-grammars"
error: Cannot build '/nix/store/jw7pvwj8n2cin9fyr7hhm5q796v4lymb-helix-runtime.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qhqs6pwqyp9163nr8m12lyxbxl919shn-helix-runtime
error: Build failed due to failed dependency
error: Cannot build '/nix/store/a609rk4y6sfqnvmvgh2cqrqw216jqc37-helix-25.07.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/53f1s7vnnk616hs0c9bfd66vb8vafyjh-helix-25.07.1
error: Build failed due to failed dependency
[0 built (1 failed), 1 copied (2.9 MiB), 708.4 KiB DL]
```
`helix.helix-unwrapped` build successfully, `helix-unwrapped` fails


```suggestion
helix.helix-unwrapped
```
