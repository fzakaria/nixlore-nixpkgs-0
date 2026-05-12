From: "moritzketzer" <moritzketzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zotero: Version=9.0.SOURCE.000000000 in application.ini breaks version-gated plugins (Better BibTeX)
Date: Tue, 12 May 2026 10:58:49 +0000
Message-ID: <519332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519332
X-GitHub-Login: moritzketzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgs.zotero` (currently 9.0.2 on `nixpkgs-unstable`, also affected: 9.0.0, 9.0.1) builds a binary whose `application.ini` contains `Version=9.0.SOURCE.000000000` instead of the real version string. This leaks into the runtime `X-Zotero-Version` HTTP header and into the JS-visible `Zotero.version`. Plugins that compare `Zotero.version` numerically silently fail to initialize. The user-visible symptom is Better BibTeX (`better-bibtex@iris-advies.com`) loading but its bootstrap registering no HTTP routes — `/better-bibtex/json-rpc` returns 404 even though `extensions.json` lists the addon as `active=true, userDisabled=false, appDisabled=false`. On the same Zotero with the same BBT `.xpi`, swapping the binary for the upstream `Zotero-9.0.3_linux-arm64.tar.xz` tarball makes BBT init successfully.

### Steps to reproduce

On `aarch64-linux` against `nixpkgs-unstable` rev producing zotero 9.0.x (verified `9.0.0` and `9.0.2`):
```bash
nix build nixpkgs#zotero
cat result/lib/app/application.ini | grep Version=
# Version=9.0.SOURCE.000000000
```
Or, against a running instance:
```bash
curl -sI http://127.0.0.1:23119/connector/ping | grep -i zotero
# X-Zotero-Version: 9.0.SOURCE.000000000
```
For comparison, the official upstream Linux tarball produces:
```
Version=9.0.3
X-Zotero-Version: 9.0.3
```
### Expected behavior

`Version=9.0.0` (or whatever the upstream tag is). No `.SOURCE.<hash>` suffix.

### Root cause trace

Upstream's `app/scripts/dir_build` invokes `app/scripts/prepare_build` with `CHANNEL="source"` and `hash=$(git rev-parse --short HEAD)`. `prepare_build` for `--channel source` performs:
```python
rev_sub_str = ".SOURCE.{0}".format(commit_hash)  # line 163
# ...
line = line.replace('.SOURCE', rev_sub_str)      # line 168
```
operating on the `version` file (content `9.0.SOURCE`). For release builds (`--channel release`) the substitution is the empty string, producing a clean `9.0`.

The existing `pkgs/by-name/zo/zotero/avoid-git.patch` in nixpkgs already addresses the `git rev-parse` failure on `fetchFromGitHub` sources:
```diff
- hash=$(git -C "$ROOT_DIR" rev-parse --short HEAD)
+ hash="0000000000000000000000000000000000000000"
```
`prepare_build` then takes `[0:9]` of that → `"000000000"`, producing the final `.SOURCE.000000000` we observe. The patch fixes the build-failure mode but preserves the bad version string.

### Suggested fix

Extend `avoid-git.patch` (or add a sibling patch) to also flip `CHANNEL`:
```diff
- CHANNEL="source"
+ CHANNEL="release"
```
`prepare_build` for `release` channel sets `rev_sub_str = ""` (line 161), so the `version` file content becomes `9.0` (or whatever) and `application.ini` is generated correctly. The hash assignment becomes dead code but is harmless to keep.

I verified locally that this produces `Version=9.0.3` and BBT loads correctly. (Verified via separate overlay using the upstream binary tarball, not via an in-nixpkgs patched build — happy to test a patched nixpkgs build if you'd like.)

### Notes on what is and isn't verified

- nixpkgs source path has no `.git` directory and `git rev-parse` exits 128 in it: verified directly (`nix build nixpkgs#zotero.src` → `ls $out/.git` → No such file or directory).
- The version-string contents in `application.ini` and the `X-Zotero-Version` header: verified directly via `cat` and `curl`.
- The BBT-init failure mode being caused *specifically* by NaN-fail on numeric `Zotero.version` comparison: **not verified from BBT source** — only the symptom (BBT silently fails on the nixpkgs build, works on the upstream tarball with proper version). The chain of "bad version string → BBT init failure" is the strongest hypothesis consistent with the observed symptoms but is not BBT-source-confirmed.

### System info

- nixpkgs HEAD (`nixpkgs-unstable`, zotero 9.0.2 today; same symptom on 9.0.0)
- Host: `aarch64-linux` (Hetzner Cloud)
- Better BibTeX v9.0.23 (`better-bibtex@iris-advies.com`)
- Upstream comparison: macOS Zotero 9.0.3 (`/Applications/Zotero.app`)

### Notes

This report was prepared with the help of an LLM-based agent (Claude); all factual claims are grounded in directly captured output (file reads, curl headers, nixpkgs source quotes). The "BBT NaN-fails" mechanism is explicitly flagged as inference.

cc @mynacol (zotero maintainer per package.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519332
