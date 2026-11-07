From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 07 Nov 2026 21:11:49 +0000
Message-ID: <584695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584695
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
`python3Packages.great-expectations` and `python3Packages.ormar`: failed because they are marked as broken. As a result, Hydra does not build them, so no store paths are available in the cache for comparison.
```
== python3Packages.great-expectations ==
this derivation will be built:
  /nix/store/g47nbql4x6g1if8npck8hb6j1lrn6gr7-source.drv
error: some outputs of '/nix/store/g47nbql4x6g1if8npck8hb6j1lrn6gr7-source.drv' are not valid, so checking is not possible
       Hint: --rebuild and --check error if the derivation was not previously built and cannot be substituted.
             Remove it to perform a fresh build, or use --repair to rewrite missing or corrupted builds in the store.
STATUS: failed (exit 1)

== python3Packages.hatch-nodejs-version ==
STATUS: success

== python3Packages.headerparser ==
STATUS: success

== python3Packages.hexbytes ==
STATUS: success

== python3Packages.jarowinkler ==
STATUS: success

== python3Packages.itypes ==
STATUS: success

== python3Packages.incomfort-client ==
STATUS: success

== python3Packages.html-tag-names ==
STATUS: success

== python3Packages.graphql-server-core ==
STATUS: success

== python3Packages.ha-mqtt-discoverable ==
STATUS: success

== python3Packages.django-markdownify ==
STATUS: success

== python3Packages.html-void-elements ==
STATUS: success

== python3Packages.jmp ==
STATUS: success

== python3Packages.icalendar-compatibility ==
STATUS: success

== python3Packages.icalendar-searcher ==
STATUS: success

== python3Packages.icalevents ==
STATUS: success

== python3Packages.jishaku ==
STATUS: success

== python3Packages.highdicom ==
STATUS: success

== python3Packages.jpype1 ==
STATUS: success

== python3Packages.iamdata ==
STATUS: success

== python3Packages.html2pdf4doc ==
STATUS: success

== python3Packages.hydra-core ==
STATUS: success

== python3Packages.image-go-nord ==
STATUS: success

== python3Packages.holidays ==
STATUS: success

== python3Packages.jobspy ==
STATUS: success

== python3Packages.jsonargparse ==
STATUS: success

== python3Packages.jsonpath-ng ==
STATUS: success

== python3Packages.kasa-crypt ==
STATUS: success

== python3Packages.lazy-loader ==
STATUS: success

== python3Packages.lanms-neo ==
STATUS: success

== python3Packages.kiss-headers ==
STATUS: success

== python3Packages.kagglesdk ==
STATUS: success

== python3Packages.llm-deepseek ==
STATUS: success

== python3Packages.kinparse ==
STATUS: success

== python3Packages.libpass ==
STATUS: success

== python3Packages.linode-api ==
STATUS: success

== python3Packages.llm-lmstudio ==
STATUS: success

== python3Packages.loqedapi ==
STATUS: success

== python3Packages.maya ==
STATUS: success

== python3Packages.matrix-nio ==
STATUS: success

== python3Packages.lsassy ==
STATUS: success

== python3Packages.maxcube-api ==
STATUS: success

== python3Packages.mdformat ==
STATUS: success

== python3Packages.jupytext ==
STATUS: success

== python3Packages.lance-namespace ==
STATUS: success

== python3Packages.ormar ==
this derivation will be built:
  /nix/store/0cw4bwfb8gdphiyaq75x9lnlqamfi9qx-source.drv
error: some outputs of '/nix/store/0cw4bwfb8gdphiyaq75x9lnlqamfi9qx-source.drv' are not valid, so checking is not possible
       Hint: --rebuild and --check error if the derivation was not previously built and cannot be substituted.
             Remove it to perform a fresh build, or use --repair to rewrite missing or corrupted builds in the store.
STATUS: failed (exit 1)

== python3Packages.mirakuru ==
STATUS: success

== python3Packages.mkdocs-custom-tags-attributes ==
STATUS: success

== python3Packages.jax ==
STATUS: success

== python3Packages.monotonic-alignment-search ==
STATUS: success

== python3Packages.mkdocs-embed-file-plugin ==
STATUS: success

== python3Packages.mqtt2influxdb ==
STATUS: success

== python3Packages.motioneye-client ==
STATUS: success

== python3Packages.nad-receiver ==
STATUS: success

== python3Packages.msgspec ==
STATUS: success

== python3Packages.nexia ==
STATUS: success

== python3Packages.nbconflux ==
STATUS: success

== python3Packages.instructor ==
STATUS: success

== python3Packages.ome-zarr-models ==
STATUS: success

== python3Packages.openapi-core ==
STATUS: success

== python3Packages.openapi-schema-validator ==
STATUS: success

== python3Packages.ormsgpack ==
STATUS: success

== python3Packages.esphome-glyphsets ==
STATUS: success

== python3Packages.omegaconf ==
STATUS: success

== python3Packages.mlx-vlm ==
STATUS: success

== python3Packages.optax ==
STATUS: success

== python3Packages.pickpack ==
STATUS: success

== python3Packages.lance-namespace-urllib3-client ==
STATUS: success

== python3Packages.moderngl-window ==
STATUS: success

== python3Packages.plover-stroke ==
STATUS: success

== python3Packages.outlines ==
STATUS: success

== python3Packages.prettytable ==
STATUS: success

== python3Packages.port-for ==
STATUS: success

== python3Packages.pendulum ==
STATUS: success

== python3Packages.preprocess-cancellation ==
STATUS: success

== python3Packages.paho-mqtt ==
STATUS: success

== python3Packages.pinecone ==
STATUS: success

== python3Packages.paho-mqtt_1 ==
STATUS: success

== python3Packages.prophet ==
STATUS: success

== python3Packages.mflux ==
STATUS: success

== python3Packages.pcffont ==
STATUS: success

== python3Packages.pip-requirements-parser ==
STATUS: success

== python3Packages.pip-tools ==
STATUS: success

== python3Packages.plexapi ==
STATUS: success

== python3Packages.py-bip39-bindings ==
STATUS: success

== python3Packages.publicsuffix2 ==
STATUS: success

== python3Packages.py-ccm15 ==
STATUS: success

== python3Packages.optiland ==
STATUS: success

== python3Packages.py-nextbusnext ==
STATUS: success

== python3Packages.py-tes ==
STATUS: success

== python3Packages.pyaussiebb ==
STATUS: success

== python3Packages.pyatmo ==
STATUS: success

== python3Packages.pycognito ==
STATUS: success

== python3Packages.pybind11-stubgen ==
STATUS: success

== python3Packages.pygmars ==
STATUS: success

== python3Packages.pyhive-integration ==
STATUS: success

== python3Packages.pyhomepilot ==
STATUS: success

== python3Packages.pygccxml ==
STATUS: success

== python3Packages.pyinputevent ==
STATUS: success

== python3Packages.pinecone-client ==
STATUS: success
```
  Changed Packages
```
python3Packages.django-markdownify
python3Packages.esphome-glyphsets
python3Packages.great-expectations
python3Packages.graphql-server-core
python3Packages.ha-mqtt-discoverable
python3Packages.headerparser
python3Packages.hatch-nodejs-version
python3Packages.hexbytes
python3Packages.highdicom
python3Packages.holidays
python3Packages.html-tag-names
python3Packages.html-void-elements
python3Packages.html2pdf4doc
python3Packages.hydra-core
python3Packages.iamdata
python3Packages.icalendar-compatibility
python3Packages.icalendar-searcher
python3Packages.icalevents
python3Packages.image-go-nord
python3Packages.incomfort-client
python3Packages.instructor
python3Packages.itypes
python3Packages.jarowinkler
python3Packages.jishaku
python3Packages.jmp
python3Packages.jpype1
python3Packages.jobspy
python3Packages.jsonargparse
python3Packages.jax
python3Packages.jsonpath-ng
python3Packages.jupytext
python3Packages.kagglesdk
python3Packages.kasa-crypt
python3Packages.kinparse
python3Packages.kiss-headers
python3Packages.lanms-neo
python3Packages.lazy-loader
python3Packages.lance-namespace-urllib3-client
python3Packages.lance-namespace
python3Packages.libpass
python3Packages.linode-api
python3Packages.llm-deepseek
python3Packages.llm-lmstudio
python3Packages.loqedapi
python3Packages.lsassy
python3Packages.matrix-nio
python3Packages.maya
python3Packages.maxcube-api
python3Packages.mdformat
python3Packages.mflux
python3Packages.mirakuru
python3Packages.mkdocs-custom-tags-attributes
python3Packages.mkdocs-embed-file-plugin
python3Packages.mlx-vlm
python3Packages.moderngl-window
python3Packages.monotonic-alignment-search
python3Packages.motioneye-client
python3Packages.mqtt2influxdb
python3Packages.msgspec
python3Packages.nad-receiver
python3Packages.nbconflux
python3Packages.nexia
python3Packages.ome-zarr-models
python3Packages.omegaconf
python3Packages.openapi-core
python3Packages.openapi-schema-validator
python3Packages.optax
python3Packages.ormar
python3Packages.ormsgpack
python3Packages.optiland
python3Packages.outlines
python3Packages.prophet
python3Packages.pickpack
python3Packages.plover-stroke
python3Packages.preprocess-cancellation
python3Packages.prettytable
python3Packages.pendulum
python3Packages.port-for
python3Packages.pinecone
python3Packages.pinecone-client
python3Packages.pcffont
python3Packages.plexapi
python3Packages.paho-mqtt
python3Packages.paho-mqtt_1
python3Packages.pip-requirements-parser
python3Packages.pip-tools
python3Packages.publicsuffix2
python3Packages.py-bip39-bindings
python3Packages.py-ccm15
python3Packages.py-nextbusnext
python3Packages.py-tes
python3Packages.pyatmo
python3Packages.pyaussiebb
python3Packages.pybind11-stubgen
python3Packages.pycognito
python3Packages.pygccxml
python3Packages.pygmars
python3Packages.pyhive-integration
python3Packages.pyhomepilot
python3Packages.pyinputevent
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584695
base-commit: 1cfb21b02a0a9b928dc0ecc8f06ed6f2c9c288bb
