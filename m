From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: remove optionalAttrs chain
Date: Mon, 27 Jul 2026 20:32:57 +0000
Message-ID: <542083.c5096499642@nixpkgs.nixlore.dev>
In-Reply-To: <542083@nixpkgs.nixlore.dev>
References: <542083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542083#issuecomment-5096499642
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
nix-repl> { ${lib.optionalDrvAttr true "foo"} = 42; }
{ foo = 42; }

nix-repl> { ${lib.optionalDrvAttr false "foo"} = 42; }
{ }

nix-repl> { ${lib.optionalDrvAttr false "foo"} = 42; } == {}
true

nix-repl> lib.optionalDrvAttr false "foo"
null

nix-repl> lib.optionalDrvAttr true "foo"
"foo"

nix-repl>
```

Seems this does the same? Or am i missing something?

Like, i understand the docs say "derivations", but it seems to be this just returns null (which does indeed work for all attr sets)
