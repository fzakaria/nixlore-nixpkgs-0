From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron*: meld electron-bin*.meta.platforms into .meta.platforms
Date: Tue, 20 Jan 2026 22:08:39 +0000
Message-ID: <471643.c3775182307@nixpkgs.nixlore.dev>
In-Reply-To: <471643@nixpkgs.nixlore.dev>
References: <471643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471643#issuecomment-3775182307
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not really like the fact that this is the first thing someone sees when they open `all-packages.nix`

Could we not just place it outside of the `let in` block into the pkgs scope.
Or if we really don't want to pollute the `pkgs.` scope, we could do this hacky solution:
```nix
  inherit
    (
      let
        # On Linux, we use source electron package. On Darwin, we use binary. Hydra
        # and other infra uses Linux package .meta.platforms to determine supported
        # platforms. It means that Hydra won't cache podman-desktop and other
        # electron-based apps on Darwin. This helper will force Linux package .meta
        # to list darwin.
        getElectronPkg =
          { src, bin }:
          (if lib.meta.availableOn stdenv.hostPlatform src then src else bin).overrideAttrs (old: {
            meta = old.meta // {
              platforms = lib.lists.unique (src.meta.platforms ++ bin.meta.platforms);
            };
          });
      in
      {

        electron_36 = electron_36-bin;
        electron_37 = getElectronPkg {
          src = electron-source.electron_37;
          bin = electron_37-bin;
        };
        electron_38 = getElectronPkg {
          src = electron-source.electron_38;
          bin = electron_38-bin;
        };
        electron_39 = getElectronPkg {
          src = electron-source.electron_39;
          bin = electron_39-bin;
        };
      }
    )
    electron_36
    electron_37
    electron_38
    electron_39
    ;
```
