From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Sat, 28 Nov 2026 00:41:19 +0000
Message-ID: <540082.c7231114447@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7231114447
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/9c08cc0c7b813136d750e11f040e56d9705c3ce2..64f40d1fcc58bad49494c596774f9d30940a85ea fixes failure of `freqtrade` on `{aarch64,x86_64}-linux` that was caused by `pnpmDeps` of its local dependency `pkgs/by-name/fr/freqtrade/frequi.nix`:
```log
[...]
error: hash mismatch in fixed-output derivation '/nix/store/zd07b03j5fgfy6335lljgdvg48yknf4v-frequi-pnpm-deps.drv':
         specified: sha256-yQ2dsfGTdMeWLI+p+U7i7njGegYTVyhM2hIhIa9YeTA=
            got:    sha256-ltrRILUNgyBzg5U6RLGq5fZ0K34dnynDFxmpBUPdMiQ=
[...]
```
`sha256-yQ2dsfGTdMeWLI+p+U7i7njGegYTVyhM2hIhIa9YeTA=` was calculated on my machine days ago: https://github.com/n0099/siye-srv-ops/commit/19a12f7d1071b39603752bccf9204b37dd7a98d9#diff-89f74162d7501e1715204d6251657365af3b68b736e14055e7bdd3fad1e93e5bR26, and it's now `sha256-ltrRILUNgyBzg5U6RLGq5fZ0K34dnynDFxmpBUPdMiQ=` after re-calculate, no idea about why hash changes.
