From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik: update and revamp module
Date: Wed, 19 Aug 2026 22:26:16 +0000
Message-ID: <553100.c5348743396@nixpkgs.nixlore.dev>
In-Reply-To: <553100@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100#issuecomment-5348743396
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the following assertions:
```nix
{
        # TODO ensure this works with install.settings being a submodule
        assertion =
          opt.install.file.highestPrio != defaultOptPrio
          -> opt.install.settings.highestPrio == defaultOptPrio;
        message = ''
          The 'services.traefik.install.file' and 'services.traefik.install.settings' options are mutually exclusive.
          It is recommended to use 'settings'.
        '';
      }
      (
        let
          isEmpty = a: (a == { } || a == [ ] || a == null);
        in
        {
          assertion =
            (opt.install.file.highestPrio != defaultOptPrio)
            -> (builtins.all isEmpty [
              cfg.routing.extraFiles
              cfg.routing.dir
              cfg.routing.file
              cfg.routing.settings
            ]);
          message = ''
            None of the routing configuration options may be used if Traefik is being managed imperatively.
            The following options have non-default values:
              - ${
                concatMapStringsSep "\n  - " (str: "'services.traefik.routing.${str}'") (
                  filter (attr: !(isEmpty cfg.routing."${attr}")) [
                    "extraFiles"
                    "dir"
                    "file"
                    "settings"
                  ]
                )
              }
          '';
        }
      )
```
And the now-unused `let` bindings:

```nix
inherit (lib)
    concatMapStringsSep
    filter
  opt = options.services.traefik;
  defaultOptPrio = (lib.mkOptionDefault { }).priority;
```

...Since I realized they unintentionally prevented the case of a user overriding the merge logic by setting the relevant option. These could be reintroduced as warnings or have an `acknowledgeWarnings` option  added to have the upside of catching configuration mistakes while allowing full control if needed.
