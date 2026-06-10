From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] taler-wallet-core: update pnpm & fetcher versions
Date: Wed, 10 Jun 2026 07:28:35 +0000
Message-ID: <530015.c4667691975@nixpkgs.nixlore.dev>
In-Reply-To: <530015@nixpkgs.nixlore.dev>
References: <530015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530015#issuecomment-4667691975
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the error consistently with `nix build -L -f . taler-wallet-core.pnpmDeps --rebuild`. When I am on 10dccd8e3804.

But I can now see the inconsistency that you are encountering, on my system as well. It failed to build the first time but at some point it suceeded.

```console
$ git show --shortstat
commit 10dccd8e38047b1090be8a9377ca96e90e6337f2
$ nix build -f . taler-wallet-core.pnpmDeps --print-out-paths
/nix/store/qz9a6254bbnhqxcwa9lrkdsk6sp3ii0g-taler-wallet-core-pnpm-deps
$ nix build -L -f . taler-wallet-core.pnpmDeps --rebuild
...
error: derivation '/nix/store/0gd9hsq79y5v6a9xw5aqsswb034p8y1v-nodejs-slim-24.15.0-source.drv' output check for 'out' contains output name 'corepack', but this is not a valid output of this derivation. (Valid outputs are [out].)
```
