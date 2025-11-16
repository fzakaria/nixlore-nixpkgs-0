From: "jstrattonsmith" <jstrattonsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscoq -> 2.3.0 & add vsrocq extension
Date: Sun, 16 Nov 2025 21:12:00 +0000
Message-ID: <460186.c3539361662@nixpkgs.nixlore.dev>
In-Reply-To: <460186@nixpkgs.nixlore.dev>
References: <460186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460186#issuecomment-3539361662
X-GitHub-Login: jstrattonsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@George-Miao, thanks for pointing this out. 

@Zimmi48, as I am relatively new to using Nix, I'm not entirely sure why this is, but will say that when I duplicated the vscoq-language-server/default.nix at rocq-modules/vsrocq-language-server/default.nix and updated what seemed to be the necessary other files to hook this in as an entirely new package, I got the following
```
ls /nix/store/7378ah6agvlanydsz6s8552ia86gspv6-ocaml4.14.2-vsrocq-language-server-2.3.3/bin
vsrocq_version_parser
```
in comparison to the newest working vscoq-language-server:
```
ls /nix/store/x494fprv0d460z93ml0c1sy2mqbl5ddk-ocaml4.14.2-vscoq-language-server-2.2.6/bin/
vscoq_version_parser       vscoqtop                   vscoqtop_proof_worker.opt  vscoqtop_tactic_worker.opt
```
which is an improvement over what George pointed out and I was seeing with just updating vscoq-language-server to 2.3.3.

This makes me wonder if either I missed something in my changes, or if there is some other thing that is supposed to happen automatically to create the vsrocqtop and friends beyond simply `nix-build -A pkgs.rocqPackages.vsrocq-language-server`. I've pushed these updates as a separate commit for context and am happy to walk it back if the intention is to continue using `vscoq-language-server`, or if there is some other larger-scale renaming that is planned in nixpkgs.
