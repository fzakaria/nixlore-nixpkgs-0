From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Sun, 15 Feb 2026 16:12:48 +0000
Message-ID: <482741.rc2809658572@nixpkgs.nixlore.dev>
In-Reply-To: <482741.rc2807331860@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev> <482741.rc2807331860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#discussion_r2809658572
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix

The correct hash should be `sha256-J1aOX3CSxkTnGnMGOa7bdhM/pPh5JIRxWkgr8bGRQFY=`.
If you want to verify that you can do:
```nix
hash=""
```
In `fetchFromGithub` and do `nix-build -A mender-artifact ` in the root your nixpkgs repo.
It should try to build it but will fail and give you the correct hash to use.

It should do something like this:
```shell
❯ nix-build -A mender-artifact
these 2 derivations will be built:
  /nix/store/0b9043zcb76hjw365qm6gww922rlblhr-source.drv
  /nix/store/ql4ccbgxb8b0f5c9ka2jh2v6ji7qvrik-mender-artifact-4.3.0.drv
this path will be fetched (0.15 MiB download, 0.73 MiB unpacked):
  /nix/store/y13dky7kb8yf2vy9n5sfhxf0n4clvkzb-nss-cacert-3.117
copying path '/nix/store/y13dky7kb8yf2vy9n5sfhxf0n4clvkzb-nss-cacert-3.117' from 'https://cache.nixos.org'...
building '/nix/store/0b9043zcb76hjw365qm6gww922rlblhr-source.drv'...
structuredAttrs is enabled

trying https://github.com/mendersoftware/mender-artifact/archive/refs/tags/4.3.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100  6309k   0  6309k   0     0  3909k     0  --:--:--  0:00:01 --:--:--  7094k
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/0b9043zcb76hjw365qm6gww922rlblhr-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-J1aOX3CSxkTnGnMGOa7bdhM/pPh5JIRxWkgr8bGRQFY=
error: Cannot build '/nix/store/ql4ccbgxb8b0f5c9ka2jh2v6ji7qvrik-mender-artifact-4.3.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mm92cgfq60wh2w1j3y5mxy6bz7n9wj0f-mender-artifact-4.3.0
```
