From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 31 Oct 2026 22:13:41 +0000
Message-ID: <581558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581558
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates some `fetchFromGitHub` calls and corresponding `github.com/<owner>/<repo>` links in the same location to point directly to canonical repositories instead of redirecting URLs.

**Motivation:**
This avoids silent failures if upstream redirects ever change or disappear, and improves reliability and reproducibility of fetches.

**How:**
Changes were generated using [this script](https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect).

**How to verify:**
You can verify that all modified package sources still build using the following script with a `changed.txt` file containing the changed package list and ./nixpkgs available.

  Verify script
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p parallel

set -u
set -e
set -o pipefail

out="result.txt"
jobs=25

: > "$out"
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p parallel

set -u
set -e
set -o pipefail

out="result.txt"
jobs=25

: > "$out"
export out

build_pkg() {
    local pkg="$1"
    local tmp tmptmp status

    tmp=$(mktemp)
    tmptmp=$(mktemp)

    printf '== %s ==\n' "$pkg" > "$tmp"

    if nix-build ./nixpkgs --attr "$pkg".src --check --no-out-link >> "$tmptmp" 2>&1; then
        status=0
        printf 'STATUS: success\n' >> "$tmp"
    else
        status=$?
        cat "$tmptmp" >> "$tmp"
        printf 'STATUS: failed (exit %s)\n' "$status" >> "$tmp"
    fi

    printf '\n' >> "$tmp"

    cat "$tmp"
 
    flock "$out" bash -c 'cat "$1" >> "$2"' _ "$tmp" "$out"

    rm -f "$tmp"
    rm -f "$tmptmp"

    return 0
}

export -f build_pkg

parallel -j "$jobs" --line-buffer build_pkg :::: ./changed.txt
```
  Verify script logs
```bash
== python3Packages.accupy ==
STATUS: success

== python3Packages.aiosolaredge ==
STATUS: success

== python3Packages.aiomqtt ==
STATUS: success

== python3Packages.astroid ==
STATUS: success

== python3Packages.aiodiscover ==
STATUS: success

== python3Packages.audioread ==
STATUS: success

== python3Packages.aiodhcpwatcher ==
STATUS: success

== python3Packages.aioslimproto ==
STATUS: success

== python3Packages.affine-gaps ==
STATUS: success

== python3Packages.airgradient ==
STATUS: success

== python3Packages.asyncinotify ==
STATUS: success

== python3Packages.async-timeout ==
STATUS: success

== python3Packages.aiodns ==
STATUS: success

== python3Packages.aiohappyeyeballs ==
STATUS: success

== python3Packages.arpy ==
STATUS: success

== python3Packages.airtouch4pyapi ==
STATUS: success

== python3Packages.async-interrupt ==
STATUS: success

== python3Packages.aiohttp-fast-zlib ==
STATUS: success

== python3Packages.airthings-ble ==
STATUS: success

== python3Packages.ahocorapy ==
STATUS: success

== python3Packages.arrow ==
STATUS: success

== python3Packages.blackrenderer ==
STATUS: success

== python3Packages.aws-lambda-builders ==
STATUS: success

== python3Packages.ax-platform ==
STATUS: success

== python3Packages.altair ==
STATUS: success

== python3Packages.bdffont ==
STATUS: success

== python3Packages.cachecontrol ==
STATUS: success

== python3Packages.blobfile ==
STATUS: success

== python3Packages.cached-ipaddress ==
STATUS: success

== python3Packages.cachelib ==
STATUS: success

== python3Packages.borb ==
STATUS: success

== python3Packages.casbin ==
STATUS: success

== python3Packages.dj-database-url ==
STATUS: success

== python3Packages.django-js-asset ==
STATUS: success

== python3Packages.cut-cross-entropy ==
STATUS: success

== python3Packages.dataclass-factory ==
STATUS: success

== python3Packages.django-mcp-server ==
STATUS: success

== python3Packages.dasbus ==
STATUS: success

== python3Packages.django-auditlog ==
STATUS: success

== python3Packages.django-axes ==
STATUS: success

== python3Packages.django-async-backend ==
STATUS: success

== python3Packages.deprecated ==
STATUS: success

== python3Packages.django-formtools ==
STATUS: success

== python3Packages.django-oauth-toolkit_2 ==
STATUS: success

== python3Packages.django-oauth-toolkit ==
STATUS: success

== python3Packages.django-debug-toolbar ==
STATUS: success

== python3Packages.commoncode ==
STATUS: success

== python3Packages.coffea ==
STATUS: success

== python3Packages.captum ==
STATUS: success

== python3Packages.container-inspector ==
STATUS: success

== python3Packages.django-rest-polymorphic ==
STATUS: success

== python3Packages.django-polymorphic ==
STATUS: success

== python3Packages.django-pghistory ==
STATUS: success

== python3Packages.django-rest-knox ==
STATUS: success

== python3Packages.django-simple-history ==
STATUS: success

== python3Packages.django-widget-tweaks ==
STATUS: success

== python3Packages.dlms-cosem ==
STATUS: success

== python3Packages.dlx ==
STATUS: success

== python3Packages.dm-haiku ==
STATUS: success

== python3Packages.dm-tree ==
STATUS: success

== python3Packages.dparse2 ==
STATUS: success

== python3Packages.ds-store ==
STATUS: success

== python3Packages.draftjs-exporter ==
STATUS: success

== python3Packages.dvc-data ==
STATUS: success

== python3Packages.dvc-gdrive ==
STATUS: success

== python3Packages.dvc-http ==
STATUS: success

== python3Packages.dm-sonnet ==
STATUS: success

== python3Packages.dvc-hdfs ==
STATUS: success

== python3Packages.dvc-objects ==
STATUS: success

== python3Packages.dvc-render ==
STATUS: success

== python3Packages.dvc-studio-client ==
STATUS: success

== python3Packages.dvc-task ==
STATUS: success

== python3Packages.dvclive ==
STATUS: success

== python3Packages.emulated-roku ==
STATUS: success

== python3Packages.energyflow ==
STATUS: success

== python3Packages.entry-points-txt ==
STATUS: success

== python3Packages.eradicate ==
STATUS: success

== python3Packages.eth-abi ==
STATUS: success

== python3Packages.eth-account ==
STATUS: success

== python3Packages.eth-bloom ==
STATUS: success

== python3Packages.eth-keys ==
STATUS: success

== python3Packages.eth-rlp ==
STATUS: success

== python3Packages.eth-tester ==
STATUS: success

== python3Packages.fingerprints ==
STATUS: success

== python3Packages.fnv-hash-fast ==
STATUS: success

== python3Packages.flowlogs-reader ==
STATUS: success

== python3Packages.fsspec-xrootd ==
STATUS: success

== python3Packages.fleep ==
STATUS: success

== python3Packages.flux-led ==
STATUS: success

== python3Packages.fastprogress ==
STATUS: success

== python3Packages.gmpy ==
STATUS: success

== python3Packages.fastcore ==
STATUS: success

== python3Packages.ghapi ==
STATUS: success

== python3Packages.flask-admin ==
STATUS: success

== python3Packages.fastapi ==
STATUS: success

== python3Packages.fairseq ==
STATUS: success

== python3Packages.google-generativeai ==
STATUS: success

== python3Packages.firecrawl-py ==
STATUS: success

== python3Packages.gmpy2 ==
STATUS: success

== python3Packages.eth-keyfile ==
STATUS: success
```
  Changed Packages
```nix
python3Packages.accupy
python3Packages.affine-gaps
python3Packages.ahocorapy
python3Packages.aiodhcpwatcher
python3Packages.aiodiscover
python3Packages.aiodns
python3Packages.aiohappyeyeballs
python3Packages.aiohttp-fast-zlib
python3Packages.aiomqtt
python3Packages.aioslimproto
python3Packages.aiosolaredge
python3Packages.airthings-ble
python3Packages.airgradient
python3Packages.airtouch4pyapi
python3Packages.altair
python3Packages.arpy
python3Packages.arrow
python3Packages.astroid
python3Packages.async-interrupt
python3Packages.async-timeout
python3Packages.asyncinotify
python3Packages.audioread
python3Packages.aws-lambda-builders
python3Packages.ax-platform
python3Packages.blackrenderer
python3Packages.bdffont
python3Packages.blobfile
python3Packages.borb
python3Packages.cachecontrol
python3Packages.cached-ipaddress
python3Packages.cachelib
python3Packages.captum
python3Packages.casbin
python3Packages.coffea
python3Packages.commoncode
python3Packages.django-auditlog
python3Packages.django-oauth-toolkit
python3Packages.dj-database-url
python3Packages.django-js-asset
python3Packages.dataclass-factory
python3Packages.dasbus
python3Packages.cut-cross-entropy
python3Packages.django-debug-toolbar
python3Packages.django-async-backend
python3Packages.deprecated
python3Packages.django-axes
python3Packages.django-mcp-server
python3Packages.django-formtools
python3Packages.django-oauth-toolkit_2
python3Packages.container-inspector
python3Packages.django-rest-polymorphic
python3Packages.django-pghistory
python3Packages.django-polymorphic
python3Packages.django-rest-knox
python3Packages.django-simple-history
python3Packages.django-widget-tweaks
python3Packages.dlms-cosem
python3Packages.dlx
python3Packages.dm-haiku
python3Packages.dm-sonnet
python3Packages.dm-tree
python3Packages.dparse2
python3Packages.draftjs-exporter
python3Packages.ds-store
python3Packages.dvc-data
python3Packages.dvc-gdrive
python3Packages.dvc-http
python3Packages.dvc-hdfs
python3Packages.dvc-objects
python3Packages.dvc-render
python3Packages.dvc-studio-client
python3Packages.dvc-task
python3Packages.dvclive
python3Packages.emulated-roku
python3Packages.energyflow
python3Packages.entry-points-txt
python3Packages.eradicate
python3Packages.eth-abi
python3Packages.eth-account
python3Packages.eth-bloom
python3Packages.eth-keyfile
python3Packages.eth-keys
python3Packages.eth-rlp
python3Packages.eth-tester
python3Packages.fastcore
python3Packages.fastapi
python3Packages.fastprogress
python3Packages.fairseq
python3Packages.fingerprints
python3Packages.firecrawl-py
python3Packages.flask-admin
python3Packages.fnv-hash-fast
python3Packages.fleep
python3Packages.flux-led
python3Packages.flowlogs-reader
python3Packages.fsspec-xrootd
python3Packages.ghapi
python3Packages.gmpy
python3Packages.gmpy2
python3Packages.google-generativeai
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581558
base-commit: 2aa80e5615b9c9c08575683e237413e6bcba6725
