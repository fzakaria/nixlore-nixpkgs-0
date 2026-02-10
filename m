From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `postgresql`: fix overrides being forgotten on `withPackages`
Date: Tue, 10 Feb 2026 19:10:32 +0000
Message-ID: <488692.c3880157740@nixpkgs.nixlore.dev>
In-Reply-To: <488692@nixpkgs.nixlore.dev>
References: <488692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488692#issuecomment-3880157740
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther  I'm not saying you're wrong, but something doesn't add up.

(im on a slightly a branch with my UWSM patches too, whoops)
```
nix-repl> postgresql_jit
«derivation /nix/store/d830vrnldiiaa9kkixk2mjxbc4sh6g5y-postgresql-and-plugins-17.7.drv»
```

and compare with

```
nix-repl> postgresql_jit.withoutJIT
«derivation /nix/store/sy43l4qi47aqsqwvm44szgz1z4q7ylv5-postgresql-and-plugins-17.7.drv»
```

what happens is that `postgresql_jit` is already a wrapped `postgresql` so we in fact go through the [`withoutJIT` defined in the wrapper](https://github.com/MagicRB/nixpkgs/blob/a1c890271242fbeb9c81ebcee9d5cc87a01e56db/pkgs/servers/sql/postgresql/generic.nix#L715). Which then filters `installedExtensions` and removes the JIT. Indeed

```
nix-repl> postgresql
«derivation /nix/store/0fpgq2mksksn4bn3p8isankbgvxcn75s-postgresql-17.7.drv»

nix-repl> postgresql.withoutJIT
«derivation /nix/store/0fpgq2mksksn4bn3p8isankbgvxcn75s-postgresql-17.7.drv»
```
`withoutJIT` on a unwrapped `postgresql` is a no-op, which in my mind makes sense.

To be completely fair with you, I did not account for this in my initial mental model of the `postgresql` package, but it seems like I might have gotten it right by accident anyway :) ofc I could be missing something, I don't know the `pkgs` part of nixpkgs nearly as well as the NixOS part...

As a final point of support for my argument:

```
nix-repl> postgresql_jit.installedExtensions            
[
  «derivation /nix/store/0fpgq2mksksn4bn3p8isankbgvxcn75s-postgresql-17.7.drv»
]
nix-repl> postgresql_jit.withoutJIT.installedExtensions
[ ]
```

so I think this works as intended?

P.S. this PR does fix the bug I was encountering, specifically changing the `NAMEDATALEN` compile time CPP define to increase the max table name size... don't ask
