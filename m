From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Fri, 08 May 2026 20:29:34 +0000
Message-ID: <508784.c4409620239@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4409620239
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think unpacking it and repacking it is probably the best idea. Strangely enough if you use `id_` it fails but `if_` works.

Can you confirm that the hash is the same? @pedorich-n @snue
```
> nix-build -E 'with import <nixpkgs> {}; pkgs.fetchzip { url = "https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz"; hash = lib.fakeHash; }'
this derivation will be built:
  /nix/store/ihnskwbjzz3rg9qhrbvcb6i6n5fc0sxr-source.drv
building '/nix/store/ihnskwbjzz3rg9qhrbvcb6i6n5fc0sxr-source.drv'...
structuredAttrs is enabled

trying https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100 15.78M   0 15.78M   0      0  6.71M      0           00:02          3.38M
unpacking source archive /build/agent.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/ihnskwbjzz3rg9qhrbvcb6i6n5fc0sxr-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-8ovYkvt324l6f0YT6wTG+Y2u7VaVqotAdssnNTtHIEk=
```
