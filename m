From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catch2_3: 3.9.1 -> 3.10.0
Date: Thu, 04 Sep 2025 21:21:57 +0000
Message-ID: <439991.c3255752962@nixpkgs.nixlore.dev>
In-Reply-To: <439991@nixpkgs.nixlore.dev>
References: <439991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439991#issuecomment-3255752962
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I tried to update `spdlog` I stumbled on broken `lokinet`:
```
$ nix build --no-link github:NixOS/nixpkgs/pull/439991/merge#lokinet
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'lokinet-0.9.13'
         whose name attribute is located at /nix/store/4dwwn2wpzmcjsc9lwb3qn86dj4dl9pmi-source/pkgs/stdenv/generic/make-derivation.nix:539:13

       … while evaluating attribute 'buildInputs' of derivation 'lokinet-0.9.13'
         at /nix/store/4dwwn2wpzmcjsc9lwb3qn86dj4dl9pmi-source/pkgs/stdenv/generic/make-derivation.nix:591:13:
          590|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          591|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          592|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'fmt'
       at /nix/store/4dwwn2wpzmcjsc9lwb3qn86dj4dl9pmi-source/pkgs/by-name/sp/spdlog/package.nix:1:1:
            1| {
             | ^
            2|   lib,
```
