From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `postgresql`: fix overrides being forgotten on `withPackages`
Date: Mon, 09 Feb 2026 20:51:14 +0000
Message-ID: <488692.r3775300952@nixpkgs.nixlore.dev>
In-Reply-To: <488692@nixpkgs.nixlore.dev>
References: <488692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488692#pullrequestreview-3775300952
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately this is now broken. For example, on this branch:

```
nix-repl> postgresql_jit.withoutJIT
«derivation /nix/store/mg90zlx06rkmy2yj2wwxgj901n2nldxn-postgresql-and-plugins-17.7.drv»

nix-repl> postgresql.withoutJIT
«derivation /nix/store/0fpgq2mksksn4bn3p8isankbgvxcn75s-postgresql-17.7.drv»
```

You can see that `withoutJIT` is now just a no-op.

There is a reason for the `this` binding.
