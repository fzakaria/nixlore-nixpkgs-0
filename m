From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] c3nav: init at 39c3; nixos/c3nav: init
Date: Thu, 02 Jul 2026 12:46:34 +0000
Message-ID: <534671.rc3513097294@nixpkgs.nixlore.dev>
In-Reply-To: <534671.patch.7233d9007db7@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev> <534671.patch.7233d9007db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671#discussion_r3513097294
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c3nav.nix b/nixos/modules/services/web-apps/c3nav.nix
> @@ -0,0 +1,484 @@
> [...]
> +          };
> +        };
> +      };
> +      default = { };
> +      description = ''
> +        C3nav configuration as a Nix attribute set. All settings can also be passed
> +        from the environment.
> +      '';

How can users look up the config structure? There is no `c3nav.cfg` in the repo, just this (reformatted):

```python

env = Env()
C3NAV_CONFIG = config = C3navConfigParser(env=env)
if "C3NAV_CONFIG" in env:
    # if a config file is explicitly defined, make sure we can read it.
    env.path("C3NAV_CONFIG").open("r")

config.read(
    [
        "/etc/c3nav/c3nav.cfg",
        os.path.expanduser("~/.c3nav.cfg"),
        env.str("C3NAV_CONFIG", "c3nav.cfg"),
    ],
    encoding="utf-8",
)
```
