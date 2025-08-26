From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Tue, 26 Aug 2025 18:37:45 +0000
Message-ID: <436857.c3225293819@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3225293819
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KFearsoff: your suggestion is a silent breaking change (or at least I understand it this way, see below).  
I believe your suggestion is too @nullcubee.
With the instance name `my-instance`:

- Current default `BIND`: `/run/anubis/my-instance.sock`.
- New default `BIND`: `/run/anubis/my-instance/my-instance.sock`.
- Current default `METRICS_BIND`: `/run/anubis/my-instance-metrics.sock`.
- New default `METRICS_BIND`: `/run/anubis/my-instance/my-instance-metrics.sock`.

A user having configured `services.anubis."my-instance" = {...}`, relying on default `BIND` and `METRICS_BIND` and using `/run/anubis/my-instance.sock` in their nginx configuration would have their setup silently broken upon rebuilding NixOS.  
The impact of "silently broken" means their website is unreachable for example.  

Personally I would prefer a breaking change that warns me and prevents NixOS rebuild to apply rather trying to figure out why my setup is not working anymore.

Still I believe we can achieve it **without a breaking change**.  
The idea would be to infer `RuntimeDirectory` directly from `BIND` and `METRICS_BIND`.

Example:

https://github.com/godelized/nixpkgs/blob/133b69e23fa89f86bd7d2f6b8cfe4f4c2f5bd5b0/nixos/modules/services/networking/anubis.nix#L279-L282

```nix
          RuntimeDirectory = lib.unique (
            lib.map (p: lib.removePrefix "/run/" (builtins.dirOf p))
            (lib.filter (lib.hasPrefix "/run") [instance.settings.BIND instance.settings.METRICS_BIND])
          );
```
