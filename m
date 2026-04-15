From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrtag: 0.20.0 -> 0.31.0
Date: Wed, 15 Apr 2026 01:02:16 +0000
Message-ID: <510137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510137
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[0.31.0](https://github.com/sentriz/wrtag/compare/v0.30.0...v0.31.0) (2026-05-15)
Features

normtag: add more artist credits ([fec4b6e](https://github.com/sentriz/wrtag/commit/fec4b6e433cb860ca27dd367d84278f90c7bda21))
wrtag: trim very long filenames ([6b34ac7](https://github.com/sentriz/wrtag/commit/6b34ac7109150372997de535961f40260450e24b)), closes https://github.com/sentriz/wrtag/issues/224

Bug Fixes

coverparse: filter more spectrograms ([4a6b4fd](https://github.com/sentriz/wrtag/commit/4a6b4fde187095d0de91adb0732cc05cd62b5e3b))
test: skip case sensitivity check on darwin (https://github.com/sentriz/wrtag/issues/219) ([1152eb6](https://github.com/sentriz/wrtag/commit/1152eb65fa9e6922037d3c7e853d6038b274d51b))

**0.30.0**
<h3>⚠ BREAKING CHANGES</h3>

- **wrtag:** revise path-format template data for media-aware tracks

v0.2x | v0.30.0 | notes
-- | -- | --
.TrackNum | .Track.Position | now uses MusicBrainz's real position (per-disc)
len .Tracks | .Media.TrackCount | track count is now per-medium, not total
.Tracks |   | (removed)
  | .Media | (new) access to the current medium (disc)
  | .Media.Position | (new) disc number

**Common find-and-replace in your config:**

- `.TrackNum` -&gt; `.Track.Position`
- `len .Tracks` -&gt; `.Media.TrackCount`
- `{{ pad0 2 .TrackNum }}` -&gt; `{{ pad0 2 .Track.Position }}`
- `{{ len .Tracks | pad0 2 }}` -&gt; `{{ .Media.TrackCount | pad0 2 }}`

<h3>Features</h3>

- **pathformat:** add validations for multi disc releases (9ea5bec <https://github.com/sentriz/wrtag/commit/9ea5bec4de9c13e5f9dabffecc26073d326f988f>)
- **pathformat:** validate that there is always a safepath (3eaa31b <https://github.com/sentriz/wrtag/commit/3eaa31b64e5df7a96b8f669c20b752c20759b440>)
- separate rate limiting from timeouts (b9e9a70 <https://github.com/sentriz/wrtag/commit/b9e9a7055c81dfc642d49a71fb11889977406fb7>)
- **wrtag:** add file-mode option to chmod files with respect to umask (05f31c9 <https://github.com/sentriz/wrtag/commit/05f31c94726d948586e668ff839729b5c0c2bde6>), closes #204 <https://github.com/sentriz/wrtag/issues/204>
- **wrtag:** filter out data tracks (ce435d1 <https://github.com/sentriz/wrtag/commit/ce435d12e3c57c37ee8a05412a255af242370179>), closes #202 <https://github.com/sentriz/wrtag/issues/202>
- **wrtagflag:** add hint for v0.30.0 migration (ba07e0c <https://github.com/sentriz/wrtag/commit/ba07e0c51f6660cf7c48b3dda1310accd85070e6>)
- **wrtag:** revise path-format template data for media-aware tracks (c48707b <https://github.com/sentriz/wrtag/commit/c48707b6061df4473d2457c4d1f41d638ef4a132>), closes #165 <https://github.com/sentriz/wrtag/issues/165> #177 <https://github.com/sentriz/wrtag/issues/177> #199 <https://github.com/sentriz/wrtag/issues/199>
- **wrtag:** write disc information (b9934f9 <https://github.com/sentriz/wrtag/commit/b9934f96fd822f1900e56c22bddaced15c54aa87>)
- **wrtag:** write track and disc total (3d7fa95 <https://github.com/sentriz/wrtag/commit/3d7fa9536d46e8b393c561f8e970fc9a21e3f3a4>)

<h3>Bug Fixes</h3>

- **docker:** tolerate existing user on container restart (1e6eba7 <https://github.com/sentriz/wrtag/commit/1e6eba7a37c054b798932d62cc29caa05118e2ed>), closes #216 <https://github.com/sentriz/wrtag/issues/216>
- **pathformat:** populate example IDs during validation (fd6f2f4 <https://github.com/sentriz/wrtag/commit/fd6f2f49a87644c1d8c33e7cc7f5585c8d434661>), closes #215 <https://github.com/sentriz/wrtag/issues/215>
- **wrtag:** resolve symlinks in dest paths to prevent trim deleting tracks (7054606 <https://github.com/sentriz/wrtag/commit/705460663db2292b6f53422f61178b1ffae4fd12>), closes #214 <https://github.com/sentriz/wrtag/issues/214>
- **wrtag:** run HTTP timeouts after rate limiter (cebbf0a <https://github.com/sentriz/wrtag/commit/cebbf0aa526649b4bb55a9296a7c0ddd20d48640>), closes #201 <https://github.com/sentriz/wrtag/issues/201>
- **wrtagweb:** recover enqueued jobs on startup (09b6f0e <https://github.com/sentriz/wrtag/commit/09b6f0e54f9288c851ad3ed2304fa1353e163212>), closes #217 <https://github.com/sentriz/wrtag/issues/217>

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [X]  [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510137
base-commit: 84aceb4288d260c86c624ca926cd402557a6cf67
