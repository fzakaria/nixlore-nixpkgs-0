From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Low-hanging fruit to make everyone's lives easier
Date: Sun, 11 Jan 2026 14:34:12 +0000
Message-ID: <478862.c3734647399@nixpkgs.nixlore.dev>
In-Reply-To: <478862@nixpkgs.nixlore.dev>
References: <478862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478862#issuecomment-3734647399
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be possible to adapt [my nixpkgs failure notify](https://github.com/Sigmanificient/nixpkgs-failure-notify) in order to:
- find the packages that has been broken since n amount of time
- retrieve maintainers of new broken packages in staging

See [`result-packed.csv`](https://github.com/Sigmanificient/nixpkgs-failure-notify/blob/results/results/4-failures-packed.csv) which is populated with latest hydra failures (master) every few hours. Using that, i have made a list of packages broken for the past 3 month:

  `results` (105 matches)
```
- arduino-create-agent
- bodyclose
- cairo-lang
- cc-tool
- cmtk
- curl-impersonate-ff
- degit
- exhaustive
- frawk
- freepv
- gerbil
- gerbil-unstable
- gluesql
- goconvey
- gomacro
- gophernotes
- gorm-gentool
- gossip
- gpx
- gqlint
- id
- imageworsener
- junkie
- kubectl-kcl
- libgda5
- llpp
- luajitPackages.lrexlib-gnu
- luajitPackages.lua-cmsgpack
- makehuman
- manticoresearch
- meli
- mspds
- neverest
- obitools3
- opencolorio_1
- openexrid-unstable
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresql17Packages.omnigres
- postgresql18Packages.omnigres
- postgresqlPackages.omnigres
- pq-cli
- pvsneslib
- pyinfra
- python312Packages.aiorwlock
- python312Packages.clr-loader
- python312Packages.devito
- python312Packages.diofant
- python312Packages.esig
- python312Packages.flask-alembic
- python312Packages.funsor
- python312Packages.galario
- python312Packages.hid-parser
- python312Packages.line-profiler
- python312Packages.openfga-sdk
- python312Packages.opentelemetry-instrumentation-botocore
- python312Packages.protobuf4
- python312Packages.py-multiaddr
- python312Packages.py-slvs
- python312Packages.pycangjie
- python312Packages.pyinfra
- python312Packages.pymssql
- python312Packages.pyrevolve
- python312Packages.python-binance
- python312Packages.ratarmountcore
- python312Packages.redbaron
- python312Packages.scrapy-fake-useragent
- python312Packages.scrapy-splash
- python312Packages.xtensor-python
- python313Packages.aiorwlock
- python313Packages.cexprtk
- python313Packages.clr-loader
- python313Packages.cyclonedds-python
- python313Packages.devito
- python313Packages.diofant
- python313Packages.esig
- python313Packages.funsor
- python313Packages.hebg
- python313Packages.line-profiler
- python313Packages.opentelemetry-instrumentation-botocore
- python313Packages.protobuf4
- python313Packages.py-multiaddr
- python313Packages.py-slvs
- python313Packages.pyinfra
- python313Packages.pymssql
- python313Packages.pysqlcipher3
- python313Packages.python-binance
- python313Packages.ratarmountcore
- python313Packages.redbaron
- python313Packages.scrapy-fake-useragent
- python313Packages.scrapy-splash
- python313Packages.xtensor-python
- quast
- radiance
- skypilot
- smuxi
- snowflake-cli
- sptk
- stract
- sympa
- tau-hydrogen
- tests.build-environment-info
- vangers
- vowpal-wabbit
```
  `script` (python)
```py
#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p 'python3.withPackages (p: [ p.requests ])'

import csv
import requests
from io import StringIO

BASE_URL = (
    "https://raw.githubusercontent.com/Sigmanificient/nixpkgs-failure-notify/"
    "{commit}/results/4-failures-packed.csv"
)

URL_A = BASE_URL.format(commit="aaa9108054145741a12592d667ca6cf7d04c5262") # today

# 1 month ago (also my birthday :D)
# URL_B = BASE_URL.format(commit="02d6c52bd3a668e8bd5625a91dd98db6456edf04") 

# 2 month ago
# URL_B = BASE_URL.format(commit="599b59edc34e3574c05d66342ad6af1a3536d405")

# 3 month ago
URL_B = BASE_URL.format(commit="f1ad324e7b6c001345c3be46281631e9f1d1dac5")


def load_csv(url: str) -> set[str]:
    resp = requests.get(url, timeout=10)
    resp.raise_for_status()

    return {
        row[0] # only keep the name of the ones with failures on all systems
        for row in csv.reader(StringIO(resp.text))
        if all(col[1::].strip() != "" for col in row)
    }


def main():
    common = sorted(load_csv(URL_A) & load_csv(URL_B))

    print('\n'.join('- ' + name for name in common))
    print("found", len(common))


if __name__ == "__main__":
    main()
```
*While this is a first step, it might need to be strengthen to ensure listed packages are not just been broken in the 2 picked dates*

##

  I also have this nix-based script that collect all packages without an attached `meta.maintainer`, which could be useful or the unmaintained packages <https://github.com/NixOS/rfcs/blob/master/rfcs/0180-broken-package-removal.md#unmaintained-packages> part of RFC 180. I'm not sure how to tackle the requirement "that do not have any dependent packages"
```nix
/**
  nix eval --impure  --json --expr '
    (import ./list-my-packages.nix) { pkgs = import <nixpkgs> {}; }'
*/
{ pkgs }:

let
  # Borrowed from maintainers/scripts/check-hydra-by-maintainer.nix
  inherit (pkgs) lib;

  packagesWith =
    cond: prefix: set:
    (lib.flatten (
      lib.mapAttrsToList (
        name: pkg:
        let
          result = builtins.tryEval (
            if lib.isDerivation pkg && cond name pkg then
              [ "${prefix}${name}" ]
            else if
              pkg.recurseForDerivations or false || pkg.recurseForRelease or false
            # then packagesWith cond return pkg
            then
              packagesWith cond "${name}." pkg
            else
              [ ]
          );
        in
        if result.success then result.value else [ ]
      ) set
    ));

  packages = packagesWith
      (
        name: pkg:
        (
          !(builtins.hasAttr "meta" pkg)
          || !(builtins.hasAttr "maintainers" pkg.meta)
          || pkg.meta.maintainers == []
        )
      )
      ""
      pkgs;

   all-packages = packagesWith (name: pkg: true) "" pkgs;

in
{
  total = builtins.length all-packages;
  maintainerless = builtins.length packages;
}
```
