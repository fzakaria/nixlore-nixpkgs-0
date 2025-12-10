From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.bc-mbedtls: fix build with gcc15
Date: Wed, 10 Dec 2025 18:16:43 +0000
Message-ID: <469607.c3638378129@nixpkgs.nixlore.dev>
In-Reply-To: <469607@nixpkgs.nixlore.dev>
References: <469607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469607#issuecomment-3638378129
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469607`
Commit: `74f17d24d3e4f15f09376edafc7667e33312d3d1`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- libosmoabis
- linphonePackages.bctoolbox
- linphonePackages.belcard
- linphonePackages.belle-sip
- linphonePackages.belr
- linphonePackages.bzrtp
- linphonePackages.liblinphone
- linphonePackages.lime
- linphonePackages.linphone-desktop
- linphonePackages.mediastreamer2
- linphonePackages.msopenh264
- linphonePackages.ortp
- msilbc
- osmo-bsc
- osmo-bts
- osmo-hlr
- osmo-hnodeb
- osmo-mgw
- osmo-msc
- osmo-sgsn
- trx

  :white_check_mark: 1 package built:

- linphonePackages.bc-mbedtls

---

Something weird is going on with `linphonePackages.ortp.src` (`linphone-sdk` monorepo):
```text
fatal: unable to access 'https://gitlab.linphone.org/BC/public/external/openh264.git/': Failed to connect to gitlab.linphone.org port 443 after 81 ms: Could not connect to server
fatal: Fetched in submodule path 'external/openh264', but it did not contain 5ac757be463248e36fcde4c5417d4ac6e04a9051. Direct fetching of that commit failed.
fatal: unable to access 'https://gitlab.linphone.org/BC/public/external/openh264.git/': Failed to connect to gitlab.linphone.org port 443 after 81 ms: Could not connect to server
Unable to fetch in submodule path 'external/openh264'; trying to directly fetch 5ac757be463248e36fcde4c5417d4ac6e04a9051:
fatal: unable to access 'https://gitlab.linphone.org/BC/public/external/openh264.git/': Failed to connect to gitlab.linphone.org port 443 after 81 ms: Could not connect to server
fatal: Fetched in submodule path 'external/openh264', but it did not contain 5ac757be463248e36fcde4c5417d4ac6e04a9051. Direct fetching of that commit failed.
```
Maybe it is my connection or gitlab instance cannot handle fetching ~50 included submodules.

Same thing seems to happen on hydra after #468959 (update to `5.4.67` sdk version):
https://hydra.nixos.org/build/316108866
Build of `/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source` failed.
`linphonePackages.bc-mbedtls` builds fine.
