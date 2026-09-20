From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.70.0 -> 0.71.0
Date: Sun, 20 Sep 2026 21:35:39 +0000
Message-ID: <564759.c5752829209@nixpkgs.nixlore.dev>
In-Reply-To: <564759@nixpkgs.nixlore.dev>
References: <564759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564759#issuecomment-5752829209
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken `nix-build -A tests.lib-tests` on aarch64-darwin

```
nix-build -A tests.lib-tests
these 2 derivations will be built:
  /nix/store/ysw9hwsifzn0hj1si6lcwi2wmdpjn33w-lib-cross-eval-merge-v2.drv
  /nix/store/kzda33zvnw8jy85n6gv0i9949qd56sy3-nixpkgs-lib-tests.drv
building '/nix/store/ysw9hwsifzn0hj1si6lcwi2wmdpjn33w-lib-cross-eval-merge-v2.drv'...
error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted ["/nix/var/nix/profiles/per-user/root/channels/nixpkgs"]
error: Cannot build '/nix/store/ysw9hwsifzn0hj1si6lcwi2wmdpjn33w-lib-cross-eval-merge-v2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0m6460m2cww5djrgjiq2483p8z8mlpmp-lib-cross-eval-merge-v2
       Last 1 log lines:
       > error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted ["/nix/var/nix/profiles/per-user/root/channels/nixpkgs"]
       For full logs, run:
         nix log /nix/store/ysw9hwsifzn0hj1si6lcwi2wmdpjn33w-lib-cross-eval-merge-v2.drv
error: Cannot build '/nix/store/kzda33zvnw8jy85n6gv0i9949qd56sy3-nixpkgs-lib-tests.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/22xczs0vvmcfigj6rap4ramh57cya6pi-nixpkgs-lib-tests
```
