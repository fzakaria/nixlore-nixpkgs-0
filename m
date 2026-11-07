From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 07 Nov 2026 23:14:52 +0000
Message-ID: <584737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584737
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
`python3Packages.pysc2`: marked as unfree
  `python3Packages.qiskit-machine-learning`, `python3Packages.shazamio`, `python3Packages.solo-python`: marked as broken
  `python3Packages.restfly`, `python3Packages.webexteamssdk`: already existing hash mismatch
  `unftp`: build failed so hydra didn't cache it
```
== python3Packages.pysc2 ==
this derivation will be built:
  /nix/store/s6hi97wfyc0jxl7v6fy7vxmf75mi33dg-source.drv
error: some outputs of '/nix/store/s6hi97wfyc0jxl7v6fy7vxmf75mi33dg-source.drv' are not valid, so checking is not possible
       Hint: --rebuild and --check error if the derivation was not previously built and cannot be substituted.
             Remove it to perform a fresh build, or use --repair to rewrite missing or corrupted builds in the store.
STATUS: failed (exit 1)

== python3Packages.pylint-plugin-utils ==
STATUS: success

== python3Packages.pylint-celery ==
STATUS: success

== python3Packages.pyserial-asyncio-fast ==
STATUS: success

== python3Packages.pymarshal ==
STATUS: success

== python3Packages.pyspcwebgw ==
STATUS: success

== python3Packages.python-pkcs11 ==
STATUS: success

== python3Packages.python-kadmin-rs ==
STATUS: success

== python3Packages.python-xapp ==
STATUS: success

== python3Packages.pytest-markdown-docs ==
STATUS: success

== python3Packages.pymonoprice ==
STATUS: success

== python3Packages.pyvera ==
STATUS: success

== python3Packages.pytest-voluptuous ==
STATUS: success

== python3Packages.pytest-random-order ==
STATUS: success

== python3Packages.pyweatherflowudp ==
STATUS: success

== python3Packages.python-linkplay ==
STATUS: success

== python3Packages.qiskit-machine-learning ==
this derivation will be built:
  /nix/store/bgi9q2v7zbdg5lhmzwfyd48fwickkwl6-source.drv
error: some outputs of '/nix/store/bgi9q2v7zbdg5lhmzwfyd48fwickkwl6-source.drv' are not valid, so checking is not possible
       Hint: --rebuild and --check error if the derivation was not previously built and cannot be substituted.
             Remove it to perform a fresh build, or use --repair to rewrite missing or corrupted builds in the store.
STATUS: failed (exit 1)

== python3Packages.pyswitchbot ==
STATUS: success

== python3Packages.pylint-django ==
STATUS: success

== python3Packages.pypaperless ==
STATUS: success

== python3Packages.python-homewizard-energy ==
STATUS: success

== python3Packages.pymupdf4llm ==
STATUS: success

== python3Packages.pyxbe ==
STATUS: success

== python3Packages.pysmartthings ==
STATUS: success

== python3Packages.pyyardian ==
STATUS: success

== python3Packages.pymoo ==
STATUS: success

== python3Packages.recommonmark ==
STATUS: success

== python3Packages.rapidfuzz-capi ==
STATUS: success

== python3Packages.reedsolo ==
STATUS: success

== python3Packages.reorder-python-imports ==
STATUS: success

== python3Packages.requirements-detector ==
STATUS: success

== python3Packages.rtf-tokenize ==
STATUS: success

== python3Packages.rlp ==
STATUS: success

== python3Packages.samplerate-ledfx ==
STATUS: success

== python3Packages.shazamio ==
this derivation will be built:
  /nix/store/3rxr3pdkwpdg9ksl81m7kkykxj2rl94y-source.drv
error: some outputs of '/nix/store/3rxr3pdkwpdg9ksl81m7kkykxj2rl94y-source.drv' are not valid, so checking is not possible
       Hint: --rebuild and --check error if the derivation was not previously built and cannot be substituted.
             Remove it to perform a fresh build, or use --repair to rewrite missing or corrupted builds in the store.
STATUS: failed (exit 1)

== python3Packages.secure ==
STATUS: success

== python3Packages.rapidfuzz ==
STATUS: success

== python3Packages.restfly ==
this path will be fetched (121.6 KiB download, 601.0 KiB unpacked):
  /nix/store/ypf6y9lkpz95a1ncdn6088ps14g2j6ih-source
copying path '/nix/store/ypf6y9lkpz95a1ncdn6088ps14g2j6ih-source' from 'https://cache.nixos.org'...
checking outputs of '/nix/store/v2lzwvv7lra8k7zjj5sz3ndqq35fnz68-source.drv'...

trying https://github.com/librestfly/restfly/archive/refs/tags/v2.0.5.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0

  0      0   0      0   0      0      0      0           00:10              0
100  77857   0  77857   0      0   7011      0           00:11          76941
100 191.8k   0 191.8k   0      0  16792      0           00:11          76941
100 191.8k   0 191.8k   0      0  16792      0           00:11          76941
100 191.8k   0 191.8k   0      0  16792      0           00:11          76941
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/v2lzwvv7lra8k7zjj5sz3ndqq35fnz68-source.drv':
         specified: sha256-RE1k0orzDAqGSRfGaMrZ2gKXKVYt/lIYm+fn5HP3POA=
            got:    sha256-rEqSzH3W1MvICMwMIH+pnhgh00LvlBm8GZZDbqFJFGU=
STATUS: failed (exit 1)

== python3Packages.scmrepo ==
STATUS: success

== python3Packages.riscv-isac ==
STATUS: success

== python3Packages.send2trash ==
STATUS: success

== python3Packages.solo-python ==
this derivation will be built:
  /nix/store/m5ja0z0hwiqq20f5sllicil42jk93pwh-source.drv
error: some outputs of '/nix/store/m5ja0z0hwiqq20f5sllicil42jk93pwh-source.drv' are not valid, so checking is not possible
       Hint: --rebuild and --check error if the derivation was not previously built and cannot be substituted.
             Remove it to perform a fresh build, or use --repair to rewrite missing or corrupted builds in the store.
STATUS: failed (exit 1)

== python3Packages.qtconsole ==
STATUS: success

== python3Packages.safetensors ==
STATUS: success

== python3Packages.qiskit-finance ==
STATUS: success

== python3Packages.sendspin ==
STATUS: success

== python3Packages.serializable ==
STATUS: success

== python3Packages.sigparse ==
STATUS: success

== python3Packages.sharkiq ==
STATUS: success

== python3Packages.sigstore-rekor-types ==
STATUS: success

== python3Packages.rpyc ==
STATUS: success

== python3Packages.skodaconnect ==
STATUS: success

== python3Packages.sphinx-pytest ==
STATUS: success

== python3Packages.sensai-utils ==
STATUS: success

== python3Packages.smartypants ==
STATUS: success

== python3Packages.sphinx-rtd-dark-mode ==
STATUS: success

== python3Packages.smart-open ==
STATUS: success

== python3Packages.simsimd ==
STATUS: success

== python3Packages.sphinxcontrib-programoutput ==
STATUS: success

== python3Packages.sqlitedict ==
STATUS: success

== python3Packages.sqlalchemy-adapter ==
STATUS: success

== python3Packages.sqlparams ==
STATUS: success

== python3Packages.sqltrie ==
STATUS: success

== python3Packages.starlette-wtf ==
STATUS: success

== python3Packages.sphinxext-rediraffe ==
STATUS: success

== python3Packages.syncedlyrics ==
STATUS: success

== python3Packages.sphinxext-opengraph ==
STATUS: success

== python3Packages.torchsnapshot ==
STATUS: success

== python3Packages.python3-saml ==
STATUS: success

== python3Packages.trie ==
STATUS: success

== python3Packages.uart-devices ==
STATUS: success

== python3Packages.trio-websocket ==
STATUS: success

== python3Packages.ulid-transform ==
STATUS: success

== python3Packages.uri-template ==
STATUS: success

== python3Packages.unifi-discovery ==
STATUS: success

== python3Packages.urlpy ==
STATUS: success

== python3Packages.uvcclient ==
STATUS: success

== python3Packages.qiskit-optimization ==
STATUS: success

== python3Packages.tree-sitter-language-pack ==
STATUS: success

== python3Packages.warrant ==
STATUS: success

== python3Packages.wheel-filename ==
STATUS: success

== python3Packages.wtforms-sqlalchemy ==
STATUS: success

== python3Packages.x-wr-timezone ==
STATUS: success

== python3Packages.wtforms ==
STATUS: success

== python3Packages.websockets ==
STATUS: success

== unftp ==
this derivation will be built:
  /nix/store/k7m7ix8akhggqn9prq32db864j1p80m2-source.drv
error: some outputs of '/nix/store/k7m7ix8akhggqn9prq32db864j1p80m2-source.drv' are not valid, so checking is not possible
       Hint: --rebuild and --check error if the derivation was not previously built and cannot be substituted.
             Remove it to perform a fresh build, or use --repair to rewrite missing or corrupted builds in the store.
STATUS: failed (exit 1)

== python3Packages.yalexs ==
STATUS: success

== python3Packages.webexteamssdk ==
this path will be fetched (337.2 KiB download, 896.0 KiB unpacked):
  /nix/store/ba026jvqdb9a62dbx4dy8lc1xc4h0m0l-source
copying path '/nix/store/ba026jvqdb9a62dbx4dy8lc1xc4h0m0l-source' from 'https://cache.nixos.org'...
checking outputs of '/nix/store/ng23najfyqwywc8qp2dwk8grq9jv8rj0-source.drv'...

trying https://github.com/WebexCommunity/WebexPythonSDK/archive/refs/tags/v1.6.1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0

  0      0   0      0   0      0      0      0           00:10              0
100 153.4k   0 153.4k   0      0  14177      0           00:11         150.1k
100 334.9k   0 334.9k   0      0  28358      0           00:12         164.5k
100 365.3k   0 365.3k   0      0  29872      0           00:12         164.5k
100 365.3k   0 365.3k   0      0  29872      0           00:12         164.5k
100 365.3k   0 365.3k   0      0  29872      0           00:12         164.5k
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/ng23najfyqwywc8qp2dwk8grq9jv8rj0-source.drv':
         specified: sha256-xlkmXl4tVm48drXmkUijv9GNXzJcDnfSKbOMciPIRRo=
            got:    sha256-BKdeN53sADwBWy+pxdEP3kThj/GPrGoOpLANQw3/Q9Y=
STATUS: failed (exit 1)

== python3Packages.uvicorn ==
STATUS: success

== python3Packages.yte ==
STATUS: success

== python3Packages.torch-audiomentations ==
STATUS: success

== python3Packages.qiskit-nature ==
STATUS: success

== python3Packages.zipfile2 ==
STATUS: success

== python3Packages.zeroconf ==
STATUS: success

== ha-mqtt-discoverable-cli ==
STATUS: success

== fet-sh ==
STATUS: success

== nix-index-unwrapped ==
STATUS: success

== python3Packages.rioxarray ==
STATUS: success

== python3Packages.wheel-inspect ==
STATUS: success

== windowchef ==
STATUS: success

== python3Packages.web3 ==
STATUS: success

== zstd ==
STATUS: success

== python3Packages.vegafusion ==
STATUS: success

== python3Packages.webrtc-noise-gain ==
STATUS: success

== python3Packages.wasserstein ==
STATUS: success

== python3Packages.sqlmodel ==
STATUS: success

== python3Packages.sumo ==
STATUS: success

== python3Packages.ydata-profiling ==
STATUS: success

== python3Packages.pylance ==
STATUS: success

== python3Packages.stumpy ==
STATUS: success

== python3Packages.shap ==
STATUS: success
```
  Changed Packages
```
python3Packages.pylance
python3Packages.pylint-celery
python3Packages.pylint-django
python3Packages.pylint-plugin-utils
python3Packages.pymarshal
python3Packages.pymonoprice
python3Packages.pymoo
python3Packages.pymupdf4llm
python3Packages.pypaperless
python3Packages.pysc2
python3Packages.pyserial-asyncio-fast
python3Packages.pysmartthings
python3Packages.pyspcwebgw
python3Packages.pyswitchbot
python3Packages.pytest-markdown-docs
python3Packages.pytest-random-order
python3Packages.pytest-voluptuous
python3Packages.python-homewizard-energy
python3Packages.python-kadmin-rs
python3Packages.python-linkplay
python3Packages.python-pkcs11
python3Packages.python-xapp
python3Packages.python3-saml
python3Packages.pyvera
python3Packages.pyweatherflowudp
python3Packages.pyxbe
python3Packages.pyyardian
python3Packages.qiskit-finance
python3Packages.qiskit-machine-learning
python3Packages.qiskit-optimization
python3Packages.qiskit-nature
python3Packages.qtconsole
python3Packages.recommonmark
python3Packages.rapidfuzz
python3Packages.rapidfuzz-capi
python3Packages.reedsolo
python3Packages.reorder-python-imports
python3Packages.requirements-detector
python3Packages.restfly
python3Packages.rioxarray
python3Packages.riscv-isac
python3Packages.rlp
python3Packages.rpyc
python3Packages.rtf-tokenize
python3Packages.safetensors
python3Packages.samplerate-ledfx
python3Packages.scmrepo
python3Packages.secure
python3Packages.send2trash
python3Packages.sendspin
python3Packages.sensai-utils
python3Packages.serializable
python3Packages.shap
python3Packages.sharkiq
python3Packages.shazamio
python3Packages.sigparse
python3Packages.sigstore-rekor-types
python3Packages.simsimd
python3Packages.skodaconnect
python3Packages.smart-open
python3Packages.smartypants
python3Packages.solo-python
python3Packages.sphinx-pytest
python3Packages.sphinx-rtd-dark-mode
python3Packages.sphinxext-rediraffe
python3Packages.sphinxcontrib-programoutput
python3Packages.sphinxext-opengraph
python3Packages.sqlalchemy-adapter
python3Packages.sqlitedict
python3Packages.sqlparams
python3Packages.sqltrie
python3Packages.sqlmodel
python3Packages.starlette-wtf
python3Packages.stumpy
python3Packages.syncedlyrics
python3Packages.torchsnapshot
python3Packages.torch-audiomentations
python3Packages.sumo
python3Packages.trie
python3Packages.tree-sitter-language-pack
python3Packages.trio-websocket
python3Packages.uart-devices
python3Packages.ulid-transform
python3Packages.unifi-discovery
python3Packages.uri-template
python3Packages.urlpy
python3Packages.uvcclient
python3Packages.uvicorn
python3Packages.vegafusion
python3Packages.warrant
python3Packages.wasserstein
python3Packages.web3
python3Packages.webexteamssdk
python3Packages.webrtc-noise-gain
python3Packages.websockets
python3Packages.wheel-filename
python3Packages.wheel-inspect
python3Packages.wtforms-sqlalchemy
python3Packages.wtforms
python3Packages.x-wr-timezone
python3Packages.yalexs
python3Packages.ydata-profiling
python3Packages.yte
python3Packages.zeroconf
python3Packages.zipfile2
fet-sh
ha-mqtt-discoverable-cli
nix-index-unwrapped
unftp
windowchef
zstd
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584737
base-commit: c433f65acb6bd9c0ba8478bf7fd3949618b929c9
