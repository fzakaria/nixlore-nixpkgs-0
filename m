From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstatgrab: 0.92.1 -> 0.92.2
Date: Sun, 29 Nov 2026 19:23:34 +0000
Message-ID: <593372.r6104402973@nixpkgs.nixlore.dev>
In-Reply-To: <593372@nixpkgs.nixlore.dev>
References: <593372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593372#pullrequestreview-6104402973
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Unsure

License does not exactly match the upstream license.

The Nixpkgs derivation uses `lib.licenses.gpl2`.

From the upstream README ([Permalink](https://github.com/libstatgrab/libstatgrab/blob/e0011c7cbb7662a945a3ce4912acae3e5cdd09c4/README)):

> The library part of libstatgrab is licensed under the GNU LGPL, but the tools and examples are licensed under the GNU GPL.

I don't know what's the correct way to encode this in Nixpkgs metadata. Do we use `with lib.licenses; AND [ lgpl21Plus gpl2Plus ]`? Or do we add a flag to the derivation (`withTools ? true`) and decide the license depending on its value?

### LGTM

Checked the following:

- Commit message follows the rules.
- [Changelog](https://github.com/libstatgrab/libstatgrab/releases/tag/LIBSTATGRAB_0_92_2) (Release on GitHub)
- The package builds (`x86_64-linux`).
  ```shell
  nix-build -A libstatgrab https://github.com/r-ryantm/nixpkgs/archive/b042e6ae6b84a338c5bbd7b5abd9add71b5c1ca1.tar.gz
  ```
- The binary runs.
  ```shell
  ./result/bin/statgrab
  ./result/bin/saidar
  ```
