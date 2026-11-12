From: "chgardener" <chgardener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: images above ~200k px are dropped in the nixpkgs build ("could not be decoded")
Date: Thu, 12 Nov 2026 10:57:51 +0000
Message-ID: <587126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587126
X-GitHub-Login: chgardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`pkgs.opencode` cannot decode tool-result images: the `read` tool returns
`[1 image omitted: could not be decoded.]` for any image above roughly 200k
pixels, while the **official v2.2.5 linux-x64 release binary reads the same
files correctly**. Images below that threshold pass through untouched, and
attachments (`opencode run -f`) work, so the package looks fine at first.

This is not an upstream bug: same version, same model, same file, only the
build differs.

### Steps to reproduce

1. Create two PNGs from any screenshot: 480x400 (192k px, ~16 KB) and 480x600
   (288k px, ~15.6 KB — fewer bytes than the first).
2. Run the nixpkgs `opencode` and ask an agent to `read` each of them.
3. The 480x400 image is visible; the 480x600 image is replaced with
   `[1 image omitted: could not be decoded.]`.

The boundary tracks pixels, not bytes. Measured on this machine: 384x480 and
480x400 work; 480x500, 448x560 and 480x600 fail. `-f` attachments work at any
size (tested 1440x1800, 90 KB).

### Minimal reproducer
```sh
# Any 480x600 PNG works as the fixture, e.g. a screenshot crop.
nix shell nixpkgs#imagemagick -c magick input.png -crop 480x600+0+0 +repage /tmp/t500.png

nix run github:NixOS/nixpkgs/f9a75f41be3a74eab55d3a7679d34ad6cc0da977#opencode -- \
  run --standalone -m <any-vision-model> \
  "read /tmp/t500.png; reply SEE if visible, DECODE-FAILED if not"
# -> DECODE-FAILED

# Same file, official release binary:
curl -LO https://github.com/anomalyco/opencode/releases/download/v2.2.5/opencode-linux-x64.tar.gz
tar xzf opencode-linux-x64.tar.gz
./opencode run --standalone -m <any-vision-model> \
  "read /tmp/t500.png; reply SEE if visible, DECODE-FAILED if not"
# -> SEE
```
### Expected behaviour

Both builds deliver the image to the model.

### Screenshots

Not applicable.

### Relevant log output
```
[1 image omitted: could not be decoded.]
```
### Additional context

The failing code path is `Image.normalize`: it loads the Photon worker with
`import("/$bunfs/root/chunk-*.js", { with: { type: "file" } })` and hands it to
Photon. When that import throws, `normalize` yields `PhotonUnavailableError`
and the tool-result handler substitutes the omission string, which blames the
file rather than the build. Small images never reach `normalize` (core
short-circuits images within the inline limits), which is why only larger ones
fail. Upstream issue anomalyco/opencode#27109 has the same signature for
packaged builds and was closed as fixed; it does reproduce here.

Upstream `packages/cli/script/build.ts` at v2.2.5 builds
`entrypoints: ["./src/index.ts", "./src/photon-worker.ts"]` with
`splitting: true`; the derivation in
`pkgs/by-name/op/opencode/package.nix` invokes
`bun --bun ./script/build.ts --single --skip-install` (Bun 1.4.4, the same
version upstream pins). `--single` only filters build targets in that script, so
it is a suspect rather than a proven cause — the remaining difference between
the two builds is what needs bisecting.

Suggested check for the fix: a >240k px PNG must survive `read`.
Workaround for users meanwhile: attach instead of reading, or keep tool-result
images at or below 480x400.

Disclosure: this report was drafted with AI assistance and reviewed by the
submitting account owner before posting.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS (nixos-unstable, pinned nixpkgs f9a75f41be3a74eab55d3a7679d34ad6cc0da977)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/qyccs9pc22b3fvl2lxia3jagcg97dn48-source`
```
### Notify maintainers

@delafthi @DuskyElf @graham33 @xiaoxiangmoe

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a duplicate of an existing issue.
- [X] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [X] I assert that I have read the automation/AI policy and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/587126
