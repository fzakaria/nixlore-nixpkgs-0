From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Sat, 09 May 2026 00:12:09 +0000
Message-ID: <508784.c4410710304@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4410710304
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same hash with `if_` :pray: :
```
~ ❯ nix-build -E 'with import <nixpkgs> {}; pkgs.fetchzip { url = "https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz"; hash = lib.fakeHash; }'
this derivation will be built:
  /nix/store/mrn0zlqz9gaqadjdng5y14pxkqci40d0-source.drv
building '/nix/store/mrn0zlqz9gaqadjdng5y14pxkqci40d0-source.drv'...
structuredAttrs is enabled

trying https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100 15.78M   0 15.78M   0      0  2.35M      0           00:06          2.69M
unpacking source archive /build/agent.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/mrn0zlqz9gaqadjdng5y14pxkqci40d0-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-8ovYkvt324l6f0YT6wTG+Y2u7VaVqotAdssnNTtHIEk=

```
`id_` also fails for me with:
```
       > unpacking source archive /build/agent.tar.gz
       > tar: This does not look like a tar archive
       > tar: Skipping to next header
       > tar: Exiting with failure status due to previous errors
```
---

We could avoid repacking and IFD if we patch the Makefile and remove unpacking phase from there: https://github.com/netdata/netdata/blob/4eed4709942b72aad20dcaa162e5d9347e63ca08/packaging/cmake/Modules/NetdataDashboard.cmake#L50-L53
