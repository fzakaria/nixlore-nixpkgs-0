From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: guake build error: sphinx-9.1.0 not supported for interpreter python3.11
Date: Wed, 25 Feb 2026 07:14:34 +0000
Message-ID: <493913.c3957301472@nixpkgs.nixlore.dev>
In-Reply-To: <493913@nixpkgs.nixlore.dev>
References: <493913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493913#issuecomment-3957301472
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely able to reproduce:
```
❯ nix build "github:nixos/nixpkgs/master#guake" -o /tmp/guake
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/9fml915qcf0f78baalyinahffy0ij3kd-source/lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: sphinx-9.1.0 not supported for interpreter python3.11
```
I'll see if I can take a look tomorrow.
