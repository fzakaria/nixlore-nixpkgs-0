From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Wed, 13 Aug 2025 11:33:18 +0000
Message-ID: <433363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

This is my attempt to add https://github.com/GIScience/ohsome-planet, a very cool tool to convert OpenStreetMaps pbf files into geoparquet. This is very helpful on building cloud native services on top of OSM data so that client devices can directly query only the part of the larger datasets which they actually need without storing the OSM data in a separate database.

[Overture Maps](https://overturemaps.org/) exists too and shares data in a bit similiar manner but they don't include everything that OpenStreetMaps has.

It builds on my Mac but I didn't figure out how I can calculate the sha256 checksums. Sorry I'm still somewhat noob on packaging on nix but I'm willing to learn 🙇 😊.

Example usage:
```
$ nix-build -A ohsome-planet
...
Running phase: installPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-ohsome-planet-1.1.0.drv-0/ in /nix/store/942pyck6394n3w7lcd6ria54nw8258c4-ohsome-planet-1.1.0...
patching script interpreter paths in /nix/store/942pyck6394n3w7lcd6ria54nw8258c4-ohsome-planet-1.1.0
stripping (with command strip and flags -S) in  /nix/store/942pyck6394n3w7lcd6ria54nw8258c4-ohsome-planet-1.1.0/lib /nix/store/942pyck6394n3w7lcd6ria54nw8258c4-ohsome-planet-1.1.0/bin
/nix/store/942pyck6394n3w7lcd6ria54nw8258c4-ohsome-planet-1.1.0

# Download small dataset
$ curl -O https://download.geofabrik.de/europe/monaco-latest.osm.pbf

# Convert to parquet
/nix/store/942pyck6394n3w7lcd6ria54nw8258c4-ohsome-planet-1.1.0/bin/ohsome-planet contributions --pbf=monaco-latest.osm.pbf --output=parquet

# See the resulting files
$ tree parquet/contributions/latest/
out/contributions/latest/
├── node-0-21911886-latest-contribs.parquet
├── node-1-1097207537-latest-contribs.parquet
├── node-2-2341649642-latest-contribs.parquet
├── node-3-6482567748-latest-contribs.parquet
├── node-4-10110739817-latest-contribs.parquet
├── node-5-12641248321-latest-contribs.parquet
├── relation-0-latest-contribs.parquet
├── relation-1-latest-contribs.parquet
├── relation-2-latest-contribs.parquet
├── relation-3-latest-contribs.parquet
├── relation-4-latest-contribs.parquet
├── relation-5-latest-contribs.parquet
├── relation-6-latest-contribs.parquet
├── relation-7-latest-contribs.parquet
├── relation-8-latest-contribs.parquet
└── way-0-4097656-latest-contribs.parquet
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/433363
base-commit: bc51535691dc401aa18c465956226471eb02b1a2
