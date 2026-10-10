From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stockfish: 18.0 -> 19.0
Date: Sat, 10 Oct 2026 06:31:42 +0000
Message-ID: <572366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572366
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix stopped updates: https://nixpkgs-update-logs.nixos.org/stockfish/2026-10-07.log

Diff: https://github.com/official-stockfish/Stockfish/compare/sf_18...sf_19

Release: https://github.com/official-stockfish/Stockfish/releases/tag/sf_19

Also updates updateScript as required in fishnet: aee0feed85314800372d9d243ca75425c477163a

Upstream provides universal binaries in this version, but this PR does not switch to them.
```console
> printf "position startpos moves d2d4\nbench 16 1 10 current depth\n" | ./result/bin/stockfish
Stockfish 19 by the Stockfish developers (see AUTHORS file)
info string Using 1 thread

Position: 1/1 (rnbqkbnr/pppppppp/8/8/3P4/8/PPP1PPPP/RNBQKBNR b KQkq - 0 1)
info string NNUE evaluation using nn-1a298aa575a0.nnue (109MiB, (86896, 1024, 32, 32, 1))
info string Network replica 1: Shared memory.
info depth 1 seldepth 2 multipv 1 score cp -9 nodes 20 nps 20000 hashfull 0 tbhits 0 time 1 pv d7d5
info depth 2 seldepth 5 multipv 1 score cp -3 nodes 203 nps 101500 hashfull 0 tbhits 0 time 2 pv d7d5
info depth 3 seldepth 7 multipv 1 score cp -5 nodes 485 nps 161666 hashfull 0 tbhits 0 time 3 pv g8f6 c2c4
info depth 4 seldepth 8 multipv 1 score cp -5 nodes 699 nps 174750 hashfull 0 tbhits 0 time 4 pv d7d5 c2c3
info depth 5 seldepth 10 multipv 1 score cp -9 nodes 1310 nps 218333 hashfull 0 tbhits 0 time 6 pv g8f6 c2c3 c7c6
info depth 6 seldepth 8 multipv 1 score cp -9 nodes 1425 nps 237500 hashfull 0 tbhits 0 time 6 pv g8f6 c2c3 c7c6 c1f4 d7d6
info depth 7 seldepth 8 multipv 1 score cp -9 nodes 1900 nps 237500 hashfull 1 tbhits 0 time 8 pv g8f6 c2c4 e7e6 b1c3 c7c5
info depth 8 seldepth 14 multipv 1 score cp -10 nodes 5730 nps 260454 hashfull 2 tbhits 0 time 22 pv d7d5 e2e3 c7c6 c2c4 c8f5 f1e2
info depth 9 seldepth 11 multipv 1 score cp -12 nodes 7021 nps 270038 hashfull 2 tbhits 0 time 26 pv d7d5 c1f4 c8f5 g1f3
info depth 10 seldepth 13 multipv 1 score cp -13 nodes 10296 nps 264000 hashfull 3 tbhits 0 time 39 pv d7d5 c2c4 d5c4 g1f3 a7a6 a2a4 c7c6 e2e4
bestmove d7d5 ponder c2c4

===========================
Total time (ms) : 40
Nodes searched  : 10296
Nodes/second    : 257400
```
cc @luispedro @siraben @ornicar

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572366
base-commit: f4ef5195c5a91f7866890fe52aa10516781c07f7
