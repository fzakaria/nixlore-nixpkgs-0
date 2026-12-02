From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lolcode: 0.11.2 -> 1.3
Date: Wed, 02 Dec 2026 15:26:41 +0000
Message-ID: <596217.r6153841615@nixpkgs.nixlore.dev>
In-Reply-To: <596217@nixpkgs.nixlore.dev>
References: <596217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596217#pullrequestreview-6153841615
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I built on `aarch64-darwin`, I saw a discrepancy:

I ran a check:

```bash
nix-build ./nixpkgs -A lolcode.src --check

error: hash mismatch in fixed-output derivation '/nix/store/qiqnc3dw9i5jdw9nlpr5lj4gb90d9whi-source.drv':
         specified: sha256-VMBW3/sw+1kI6iuOckSPU1TIeY6QORcSfFLFkRYw3Gs=
            got:    sha256-0ULDfDkTz+kpWhiRR31wTYmx6I0Ac8/Jrfg5fXWtUhA=

```

could you fix the hash ?

also, the `1.3` package runs `v0.11.2`.

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-596217-1]$ ~/.cache/nixpkgs-review/pr-596217-1/results/lolcode-aarch64-darwin/bin/lolcode-lci -v

v0.11.2
```

nit: could you consider using `hash` instead of `sha256` and `tag` instead of `rev` ?
