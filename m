From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: Add rootDir argument
Date: Thu, 07 Aug 2025 13:03:07 +0000
Message-ID: <427165.c3164101544@nixpkgs.nixlore.dev>
In-Reply-To: <427165@nixpkgs.nixlore.dev>
References: <427165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427165#issuecomment-3164101544
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally getting to looking at this, apologies for the delay!

Two failures below, but they're both failing without this change too, so I'm not worried about those. I'll go through the actual changes shortly…

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427165`
Commit: `8dce0cde9c42c343b56fb50e92e4e5cdcfcdfaf7`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- tests.fetchtorrent.http-link-rqbit
- tests.fetchtorrent.magnet-link-rqbit

  :white_check_mark: 62 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- crate2nix
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- nixpkgs-manual
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchtorrent.http-link
- tests.fetchtorrent.magnet-link
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `aarch64-linux`

tests.fetchtorrent.http-link-rqbit
<pre>2025-08-07T11:58:38.110212Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-08-07T11:58:38.110620Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:42957
2025-08-07T11:58:38.110696Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302de7f9fcbfb4952efc784023c9
2025-08-07T11:58:38.248540Z  INFO rqbit: starting HTTP API at http://127.0.0.1:50285
2025-08-07T11:58:38.851612Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-08-07T11:58:38.851696Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-08-07T11:58:38.855724Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-08-07T11:58:39.249238Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 17, dead: 6, known: 25}
2025-08-07T11:58:40.250735Z  INFO rqbit: [0]: 1.75% (960.00Ki / 53.47Mi), ↓0.19 MiB/s, ↑0.00 MiB/s (0), ETA: 284.568s, {live: 3, queued: 16, dead: 7, known: 26}
2025-08-07T11:58:41.251817Z  INFO rqbit: [0]: 9.70% (5.18Mi / 53.47Mi), ↓1.69 MiB/s, ↑0.00 MiB/s (0), ETA: 29.729s, {live: 4, queued: 0, dead: 22, known: 26}
2025-08-07T11:58:42.253311Z  INFO rqbit: [0]: 18.23% (9.75Mi / 53.47Mi), ↓2.64 MiB/s, ↑0.00 MiB/s (0), ETA: 17.234s, {live: 5, queued: 0, dead: 22, known: 27}
2025-08-07T11:58:43.254483Z  INFO rqbit: [0]: 27.47% (14.68Mi / 53.47Mi), ↓3.17 MiB/s, ↑0.00 MiB/s (0), ETA: 12.878s, {live: 5, queued: 17, dead: 22, known: 44}
2025-08-07T11:58:44.255093Z  INFO rqbit: [0]: 41.49% (22.18Mi / 53.47Mi), ↓3.87 MiB/s, ↑0.00 MiB/s (0), ETA: 8.89s, {live: 6, queued: 30, dead: 24, known: 60}
2025-08-07T11:58:45.255766Z  INFO rqbit: [0]: 56.69% (30.31Mi / 53.47Mi), ↓5.46 MiB/s, ↑0.00 MiB/s (0), ETA: 4.814s, {live: 6, queued: 17, dead: 39, known: 62}
2025-08-07T11:58:46.257798Z  INFO rqbit: [0]: 72.23% (38.62Mi / 53.47Mi), ↓6.46 MiB/s, ↑0.00 MiB/s (0), ETA: 2.8s, {live: 6, queued: 3, dead: 53, known: 62}
2025-08-07T11:58:47.259822Z  INFO rqbit: [0]: 87.54% (46.81Mi / 53.47Mi), ↓7.19 MiB/s, ↑0.00 MiB/s (0), ETA: 1.378s, {live: 6, queued: 3, dead: 53, known: 62}
2025-08-07T11:58:48.261887Z  INFO rqbit: [0]: 97.36% (52.06Mi / 53.47Mi), ↓7.63 MiB/s, ↑0.00 MiB/s (0), ETA: 373ms, {live: 5, queued: 7, dead: 50, known: 62}
2025-08-07T11:58:49.262902Z  INFO rqbit: [0]: 99.58% (53.25Mi / 53.47Mi), ↓6.75 MiB/s, ↑0.00 MiB/s (0), ETA: 79ms, {live: 4, queued: 6, dead: 52, known: 62}
2025-08-07T11:58:49.438074Z  INFO torrent{id=0}:manage_peer{peer="194.187.251.155:62539"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-08-07T11:58:49.438283Z  INFO rqbit: All downloads completed, exiting</pre>

tests.fetchtorrent.magnet-link-rqbit
<pre>2025-08-07T11:28:50.608685Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302db21b9c7f2db080d07cc2bac7
2025-08-07T11:28:50.743443Z  INFO rqbit: starting HTTP API at http://127.0.0.1:59136
2025-08-07T11:28:51.267060Z  INFO torrent{id=0}: librqbit::session: added torrent name="The WIRED CD - Rip. Sample. Mash. Share"
2025-08-07T11:28:51.267368Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Doing initial checksum validation, this might take a while...
2025-08-07T11:28:51.272186Z  INFO torrent{id=0}:initialize_and_start: librqbit::torrent_state::initializing: Initial check results: have 0, needed 53.4Mi, total selected 53.4Mi
2025-08-07T11:28:51.744594Z  INFO rqbit: [0]: 0.00% (0 / 53.47Mi), ↓0.00 MiB/s, ↑0.00 MiB/s (0), {live: 2, queued: 16, dead: 3, known: 21}
2025-08-07T11:28:52.745646Z  INFO rqbit: [0]: 2.22% (1.18Mi / 53.47Mi), ↓0.19 MiB/s, ↑0.00 MiB/s (0), ETA: 284.532s, {live: 4, queued: 15, dead: 4, known: 23}
2025-08-07T11:28:53.746109Z  INFO rqbit: [0]: 13.09% (7.00Mi / 53.47Mi), ↓2.07 MiB/s, ↑0.00 MiB/s (0), ETA: 23.877s, {live: 4, queued: 10, dead: 17, known: 31}
2025-08-07T11:28:54.747309Z  INFO rqbit: [0]: 20.45% (10.93Mi / 53.47Mi), ↓3.18 MiB/s, ↑0.00 MiB/s (0), ETA: 13.794s, {live: 5, queued: 9, dead: 18, known: 32}
2025-08-07T11:28:55.748654Z  INFO rqbit: [0]: 28.05% (15.00Mi / 53.47Mi), ↓3.17 MiB/s, ↑0.00 MiB/s (0), ETA: 12.894s, {live: 6, queued: 17, dead: 27, known: 50}
2025-08-07T11:28:56.749124Z  INFO rqbit: [0]: 37.52% (20.06Mi / 53.47Mi), ↓3.59 MiB/s, ↑0.00 MiB/s (0), ETA: 10.013s, {live: 6, queued: 20, dead: 27, known: 53}
2025-08-07T11:28:57.750083Z  INFO rqbit: [0]: 48.51% (25.93Mi / 53.47Mi), ↓4.66 MiB/s, ↑0.00 MiB/s (0), ETA: 6.543s, {live: 5, queued: 4, dead: 44, known: 53}
2025-08-07T11:28:58.751938Z  INFO rqbit: [0]: 58.79% (31.43Mi / 53.47Mi), ↓5.05 MiB/s, ↑0.00 MiB/s (0), ETA: 4.854s, {live: 5, queued: 1, dead: 47, known: 53}
2025-08-07T11:28:59.753138Z  INFO rqbit: [0]: 69.19% (37.00Mi / 53.47Mi), ↓5.02 MiB/s, ↑0.00 MiB/s (0), ETA: 3.839s, {live: 5, queued: 1, dead: 47, known: 53}
2025-08-07T11:29:00.754832Z  INFO rqbit: [0]: 81.23% (43.43Mi / 53.47Mi), ↓5.63 MiB/s, ↑0.00 MiB/s (0), ETA: 2.328s, {live: 5, queued: 2, dead: 46, known: 53}
2025-08-07T11:29:01.755735Z  INFO rqbit: [0]: 92.52% (49.47Mi / 53.47Mi), ↓5.92 MiB/s, ↑0.00 MiB/s (0), ETA: 1.187s, {live: 4, queued: 2, dead: 47, known: 53}
2025-08-07T11:29:02.756936Z  INFO rqbit: [0]: 96.38% (51.53Mi / 53.47Mi), ↓5.59 MiB/s, ↑0.00 MiB/s (0), ETA: 548ms, {live: 4, queued: 4, dead: 45, known: 53}
2025-08-07T11:29:03.758746Z  INFO rqbit: [0]: 99.88% (53.41Mi / 53.47Mi), ↓4.87 MiB/s, ↑0.00 MiB/s (0), ETA: 141ms, {live: 4, queued: 5, dead: 44, known: 53}
2025-08-07T11:29:03.827347Z  INFO torrent{id=0}:manage_peer{peer="212.32.48.136:56462"}:peer_connection: librqbit::torrent_state::live: torrent finished downloading
2025-08-07T11:29:03.828239Z  INFO rqbit: All downloads completed, exiting</pre>
