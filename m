From: "alipatti" <alipatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia.withPackages: artifacts whose URL lacks an archive extension aren't unpacked
Date: Thu, 29 Oct 2026 15:12:04 +0000
Message-ID: <580554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580554
X-GitHub-Login: alipatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #277410 (the build failing on such URLs) and its fix #277618, which introduced the extension check below; #571467 (strict precompile) would turn the silent precompile failure noted below into a build failure.

## Problem

`pkgs/development/julia-modules/python/extract_artifacts.py` decides whether to unpack an artifact by its URL's extension:
```python
if any(parsed_url.path.endswith(x) for x in archive_extensions):
    derivation = get_archive_derivation(...)  # fetch and unpack
else:
    derivation = get_plain_derivation(...)  # plain fetchurl, kept as a file
```
But Pkg's artifact downloads are always tarballs, which Pkg unpacks into a directory. A tarball served from a URL without an extension is stored as a single file, and the package finds a file where it expects its artifact's directory. The build succeeds; the package fails at runtime. (Before #277618 such URLs failed the build, since `unpackPhase` doesn't know how to unpack a file without an extension.)

## Reproduction

MixedModelsDatasets' `TestData` artifact is at `https://osf.io/djaqb/download?version=9` (a gzipped tarball of `.arrow` files).
```nix
# repro.nix: nixpkgs at 674a202 (its extract_artifacts.py is unchanged on master)
let
  pkgs = (builtins.getFlake "github:NixOS/nixpkgs/674a2028661e550a97400c1cc992b9cca9a668a1")
    .legacyPackages.${builtins.currentSystem};
  # the official binary; its install check (julia's whole test suite) is skipped for speed
  julia = pkgs.julia_112-bin.overrideAttrs { doInstallCheck = false; };
in
(pkgs.julia_112-bin.withPackages.override { inherit julia; precompile = false; })
  [ "MixedModelsDatasets" ]
```
```sh
nix build --impure -f repro.nix -o env
JULIA_DEPOT_PATH=$(mktemp -d) ./env/bin/julia -e \
  'using MixedModelsDatasets; MixedModelsDatasets.dataset(:sleepstudy)'
# ERROR: ArgumentError: Dataset "sleepstudy" is not available.

artifact=$(grep 6d31be16850ffb7b5c0b80cb25f85b5c10df6546 \
  $(nix-store -qR ./env | grep 'julia-depot$')/depot/artifacts/Overrides.toml | cut -d'"' -f2)
file "$artifact"
# /nix/store/...-download?version=9: gzip compressed data   <- a file, not a directory
```
(With `precompile = true`, MixedModels' precompile workload fails the same way, and the build still exits 0.)

## Suggested fix

Treat every artifact download as an archive, and detect the format from its contents rather than its name, e.g. in `get_archive_derivation` set `unpackCmd = "tar -xf $curSrc";` (tar detects gzip, xz and bzip2), and drop the extension check. A workaround that confirms it: overriding julia-modules' `fetchurl` argument to untar this one URL into `$out` makes the dataset load and the workload precompile.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580554
