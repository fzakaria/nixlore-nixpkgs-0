From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Sun, 07 Jun 2026 10:22:43 +0000
Message-ID: <529095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform:
  - [x] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

The current `buildNavidromePlugin` can be improved. The function uses the official go compiler to compile to wasm. However, [the official Navidrome documentation suggests using `tinygo`](https://github.com/navidrome/navidrome/blob/master/plugins/README.md#2-build-with-tinygo-and-package-as-ndp). I updated the function to use `tinygo` and added some other minimization techniques. Using `jq` we can compress the JSON to shave off some bytes. Using `wasm-opt` we can optimize the output wasm, and using `advzip` we can get the absolute smallest zip.

I tested this by compiling all current Navidrome plugins (only 3 currently exist) and compared their sizes. `tinygo` seems to bring the size down the most:
```text
Original implementation:
-r--r--r-- 2 root root 1178497 Jan  1  1970 apple-music-plugin.ndp
-r--r--r-- 2 root root 1028163 Jan  1  1970 discord-rich-presence-plugin.ndp
-r--r--r-- 2 root root 1103376 Jan  1  1970 listenbrainz-daily-playlist.ndp

Using tinygo:
-r--r--r-- 2 root root 174271 Jan  1  1970 apple-music-plugin.ndp
-r--r--r-- 2 root root 121580 Jan  1  1970 discord-rich-presence-plugin.ndp
-r--r--r-- 2 root root 148339 Jan  1  1970 listenbrainz-daily-playlist.ndp

Using all optimizations:
-r--r--r-- 3 root root 156360 Jan  1  1970 apple-music-plugin.ndp
-r--r--r-- 2 root root 108299 Jan  1  1970 discord-rich-presence-plugin.ndp
-r--r--r-- 2 root root 132157 Jan  1  1970 listenbrainz-daily-playlist.ndp
```
`apple-music-plugin` for example can be shrunk down from ~1.1 MiB -> ~171 KiB (tinygo) -> ~153 KiB (all optimizations)

I also renamed the plugin to `buildNavidromeGoPlugin`, as the other name could suggest it supports building _any_ Navidrome plugin, although it can only build Go based Navidrome plugins.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529095
base-commit: cb2b6576d18ce0766491f16c8805df2108e86ae1
