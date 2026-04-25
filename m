From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuple: init at 3.2.0
Date: Sat, 25 Apr 2026 13:24:05 +0000
Message-ID: <495506.rc3141989964@nixpkgs.nixlore.dev>
In-Reply-To: <495506.rc3114482430@nixpkgs.nixlore.dev>
References: <495506@nixpkgs.nixlore.dev> <495506.rc3114482430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495506#discussion_r3141989964
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuple/update.sh b/pkgs/by-name/tu/tuple/update.sh
> @@ -0,0 +1,111 @@
> [...]
> +# shellcheck shell=bash
> +
> +set -euo pipefail
> +
> +cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
> +
> +# Ensure pager is unset for xq
> +unset PAGER

No, there is not. Happy to also consider another tool if there is one more conventional to query XML
```console
$ nix run nixpkgs#xq -- --help
A reimplementation of jq.

Usage: xq [OPTIONS] [QUERY]

Arguments:
  [QUERY]  The query to run [default: .]

Options:
  -f, --from-file <file>               Read query from a file instead of arg
      --input-format <INPUT_FORMAT>    Specify input format [default: json] [possible values: json, yaml]
      --json-input                     Read input as json values
      --yaml-input                     Read input as yaml values
  -R, --raw-input                      Treat each line of input will be supplied to the filter as a string. When used with --slurp, the whole input text will be supplied to the filter as a single string
  -n, --null-input                     Single null is supplied to the program. The original input can still be read via input/0 and inputs/0
  -s, --slurp                          Read input values into an array
      --output-format <OUTPUT_FORMAT>  Specify output format [default: json] [possible values: json, yaml]
      --json-output                    Write output as json values
      --yaml-output                    Write output as yaml values
  -r, --raw-output                     Output raw string if the output value was a string
  -c, --compact-output                 Compact output
  -C, --color-output                   Colorize output where possible (currently only JSON is supported)
  -M, --monochrome-output              Do not colorize output
  -v, --verbose...                     Increase logging verbosity
  -q, --quiet...                       Decrease logging verbosity
  -h, --help                           Print help
  -V, --version                        Print version
```
