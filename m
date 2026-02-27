From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildRebar3: update to use extendMkDerivation and hooks
Date: Fri, 27 Feb 2026 22:12:01 +0000
Message-ID: <493147.c3975386433@nixpkgs.nixlore.dev>
In-Reply-To: <493147@nixpkgs.nixlore.dev>
References: <493147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493147#issuecomment-3975386433
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that this change broke something about `packageName` attribute and now updater fails via `beam26Packages.rebar3.updateScript` on `master` as:

```
$ nix-instantiate -A beam26Packages.rebar3.updateScript
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'update.sh'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'text' of derivation 'update.sh'
         at pkgs/build-support/trivial-builders/default.nix:130:13:
          129|           inherit
          130|             text
             |             ^
          131|             executable

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'packageName' missing
       at pkgs/development/tools/build-managers/rebar3/default.nix:126:47:
          125|       pluginLibDirs = map (p: "${p}/lib/erlang/lib") (lib.unique (plugins ++ globalPlugins));
          126|       globalPluginNames = lib.unique (map (p: p.packageName) globalPlugins);
             |                                               ^
          127|       rebar3Patched = (
```
