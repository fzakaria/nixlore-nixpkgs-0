From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Wed, 06 May 2026 12:42:36 +0000
Message-ID: <495932.r4236104873@nixpkgs.nixlore.dev>
In-Reply-To: <495932@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#pullrequestreview-4236104873
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nix-review pr` currently fails with this error:

```
error:
       … while calling the 'listToAttrs' builtin
         at /nix/store/cvr1gxrxq32v7saxhdmi7aqpa69z718k-nixpkgs-review-3.7.0/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix:52:1:
           51|
           52| listToAttrs (concatMap getProperties attrs)
             | ^
           53|

       … while evaluating the argument passed to builtins.listToAttrs

       … while calling the 'concatMap' builtin
         at /nix/store/cvr1gxrxq32v7saxhdmi7aqpa69z718k-nixpkgs-review-3.7.0/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix:52:14:
           51|
           52| listToAttrs (concatMap getProperties attrs)
             |              ^
           53|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called without required argument 'utfcpp'
       at /Users/dwt/.cache/nixpkgs-review/pr-495932-5/nixpkgs/pkgs/applications/networking/mumble/default.nix:1:1:
            1| {
             | ^
            2|   cli11,
```

Does this need a rebase? That alias was only recently introduced into nixpkgs?

```sh
pkgs/top-level/aliases.nix
261:  utfcpp = utf8cpp; # Added 2026-04-02. preserve, reason: Upstream calls it `utfcpp`, but `utf8cpp` is as common as `utfcpp` in other distros, see https://repology.org/project/utfcpp/information

pkgs/by-name/ut/utf8cpp/package.nix
14:    repo = "utfcpp";
27:    homepage = "https://github.com/nemtrif/utfcpp";
28:    changelog = "https://github.com/nemtrif/utfcpp/releases/tag/v${finalAttrs.version}";
```
