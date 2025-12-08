From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-12-07
Date: Mon, 08 Dec 2025 05:25:03 +0000
Message-ID: <468873.c3624990626@nixpkgs.nixlore.dev>
In-Reply-To: <468873@nixpkgs.nixlore.dev>
References: <468873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468873#issuecomment-3624990626
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script failed to execute. Was I using it incorrectly? So, I manually executed the update.

  flake error
```
error:
       … in the left operand of the update (//) operator
         at /nix/store/6xiirw87j5l8n6da4ijibw90r8v1b7zh-nix-prefetch-0.4.1/lib/nix-prefetch/prelude.nix:3:46:
            2|
            3| let prelude = with prelude; import ./lib.nix // {
             |                                              ^
            4|   fetcher = if orig.fetcher == null || elem orig.fetcher.type [ "file" "attr" ]

       … while calling the 'import' builtin
         at /nix/store/6xiirw87j5l8n6da4ijibw90r8v1b7zh-nix-prefetch-0.4.1/lib/nix-prefetch/prelude.nix:3:29:
            2|
            3| let prelude = with prelude; import ./lib.nix // {
             |                             ^
            4|   fetcher = if orig.fetcher == null || elem orig.fetcher.type [ "file" "attr" ]

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: experimental Nix feature 'flakes' is disabled; add '--extra-experimental-features flakes' to enable it
```
  fix flake error
```
error:
       … while calling the 'zipAttrsWith' builtin
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/attrsets.nix:1701:5:
         1700|     in
         1701|     f [ ] [ rhs lhs ];
             |     ^
         1702|

       … while evaluating a branch condition
         at /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/attrsets.nix:1478:29:
         1477|   */
         1478|   optionalAttrs = cond: as: if cond then as else { };
             |                             ^
         1479|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a function: «lambda extendsWithExclusion @ /nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/lib/customisation.nix:846:30»
```
