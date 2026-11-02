From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Mon, 02 Nov 2026 12:01:15 +0000
Message-ID: <524420.c6576616580@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#issuecomment-6576616580
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Keep `services.pelican-panel.domain` and `services.pelican-panel.port` as-is.

Sounds fine to me

> 2. (This PR) Change `enableTraefik` to `traefik.enableProxy` (open to other name suggestions).

I agree with you that this is not meant to be in this module. I would also propose to exclude the traefik option.

> 3. (This PR or Future) Add `services.pelican-panel.webserver`, with the options `caddy` and `none`, and adjust the caddy configuration to follow `cfg.webserver` choice.

This is a great solution :+1: 

> 4. (Future) Add `services.pelican-panel.caddy.enableProxy` to use caddy as the reverse proxy implementation, as well as other relevant options.

Is not needed if `domain` is used like this:
`caddy.virtualHosts."${cfg.domain}:${cfg.port}"`
and
`APP_URL="${cfg.domain}:${cfg.port}"`

> 5. (Future) Add other webserver implementations (such as nginx)

:+1: 


I would also propose to remove:

```nix
caddy.globalConfig = mkDefault ''
  auto_https off
  admin off
'';
```
as this is a personal option has nothing to do with pelcian (correct me if I am wrong).
