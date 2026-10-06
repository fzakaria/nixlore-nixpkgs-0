From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixpkgs: Unclear semantics for `config.allowUnfreePredicate`
Date: Tue, 06 Oct 2026 19:23:47 +0000
Message-ID: <545644.c6023805522@nixpkgs.nixlore.dev>
In-Reply-To: <545644@nixpkgs.nixlore.dev>
References: <545644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545644#issuecomment-6023805522
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps it's easier to just switch to `allowUnfreePackages` which merges additively and has much better semantics for everyday use I feel?

In my personal config I have the following:

```nix
allowUnfreePredicate = pkg:
  let
    name = pkg.name or "${pkg.pname}-${pkg.version}";
  in
    lib.warn "Unfree package: ${name}" true;
```

I don't think the same can be achieved (at least currently) with `allowUnfreePackages` and/or `problems`.
