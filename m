From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.30.2 -> 1.31.0
Date: Sun, 25 Oct 2026 14:05:44 +0000
Message-ID: <577082.c6398636001@nixpkgs.nixlore.dev>
In-Reply-To: <577082@nixpkgs.nixlore.dev>
References: <577082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577082#issuecomment-6398636001
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> r-ryantm already handles this via the GitHub releases fallback. see all the changes on the file.

huh I thought r-ryantm was using `nix-shell maintainers/scripts/update.nix --argstr package freshrss`, still that maintainers script requires a passthru.updateScript defined so I think it's a reasonable thing to add.

```
❯ nix-shell maintainers/scripts/update.nix --argstr package freshrss
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:551:
       … while evaluating strict
         at «internal»:1:551:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package with an attribute name `freshrss` does not have a `passthru.updateScript` attribute defined.

       note: trace involved the following derivations:
       derivation 'nixpkgs-update-script'
```
