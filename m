From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: remove tlType, make tlDeps into a function
Date: Mon, 23 Mar 2026 08:53:36 +0000
Message-ID: <502036.r3990198591@nixpkgs.nixlore.dev>
In-Reply-To: <502036@nixpkgs.nixlore.dev>
References: <502036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502036#pullrequestreview-3990198591
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems like `pkgs.texlive.combine { inherit (pkgs.texlive) scheme-infraonly; inherit (pkgs) auto-multiple-choice; }` works on `master`, but fails on this PR with
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'texlive-combined-2025'
         whose name attribute is located at /nix/store/43naw48dbw8wakj09va4mq8q3642r3k2-source/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'buildInputs' of derivation 'texlive-combined-2025'
         at /nix/store/43naw48dbw8wakj09va4mq8q3642r3k2-source/pkgs/stdenv/generic/make-derivation.nix:588:13:
          587|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          588|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          589|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'tex' missing
       at /nix/store/43naw48dbw8wakj09va4mq8q3642r3k2-source/pkgs/tools/typesetting/tex/texlive/default.nix:243:11:
          242|         (
          243|           drvWithDeps.tex
             |           ^
          244|           // {
```
`pkgs.texliveInfraOnly.withPackages (_: [pkgs.auto-multiple-choice])` works.

Could you look into this?
