From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/displayManager: interpolate option paths; improve `defaultSession` error
Date: Tue, 02 Jun 2026 20:03:33 +0000
Message-ID: <527225.rc3344073535@nixpkgs.nixlore.dev>
In-Reply-To: <527225.patch.860db540f81d@nixpkgs.nixlore.dev>
References: <527225@nixpkgs.nixlore.dev> <527225.patch.860db540f81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527225#discussion_r3344073535
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -185,15 +189,15 @@ in
> [...]
>          assertion = cfg.defaultSession == null || lib.elem cfg.defaultSession cfg.sessionData.sessionNames;
>          message = ''
> -          Default graphical session, '${toString cfg.defaultSession}', not found.
> -          Valid names for 'services.displayManager.defaultSession' are:
> -            ${lib.concatStringsSep "\n    " cfg.sessionData.sessionNames}
> +          Default graphical session, ${toPretty cfg.defaultSession}, not found. Definitions:${lib.options.showDefs opts.defaultSession.definitionsWithLocations}.
> +          Valid names for `${opts.defaultSession}` are:
> +              ${lib.concatMapStringsSep "\n    " toPretty cfg.sessionData.sessionNames}

nit: how about

```suggestion
              ${lib.join "\n    " (map toPretty cfg.sessionData.sessionNames)}
```
