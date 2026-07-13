From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add end to end MBROLA support for eSpeak and voice tests
Date: Mon, 13 Jul 2026 14:13:18 +0000
Message-ID: <541467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541467
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

When I tested https://github.com/NixOS/nixpkgs/pull/511135 eSpeak could not find the MBROLA voices.
eSpeak check 3 places
 - $data_dir/mbrola/<voice>
 - $data_dir/mbrola/<voice>/<voice>
 - $data_dir/mbrola/voices/<voice>

However MBROLA placed its voices in
$data_dir/mbrola/voices/<voice>/<voice

I changed where mbrola-voices placed it voices to `share/mbrola/<voice>/voice>`.
I changed both MBROLA and eSpeak to use this new path.

To test if all of the voices worked I added a two tests.
One for eSpeak voices and one for MBROLA voices.

Because I now have a test I also added this to eSpeak, MBROLA, and mbrola-voices.
```
  __structuredAttrs = true;
  strictDeps = true;
```
I have a version of MBROLA were all of the voices has been made into a package set.
```nix
mbrola.withVoices(v: with: v; [
  us1
])
```
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541467
base-commit: b6af552b4b82cf0220dcabfbf383cd07083937d2
