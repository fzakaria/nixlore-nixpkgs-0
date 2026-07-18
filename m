From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: document roles-vs-enabled distinction and config ephemerality
Date: Sat, 18 Jul 2026 14:49:28 +0000
Message-ID: <541301.rc3608564222@nixpkgs.nixlore.dev>
In-Reply-To: <541301.patch.dcd1519b18cc@nixpkgs.nixlore.dev>
References: <541301@nixpkgs.nixlore.dev> <541301.patch.dcd1519b18cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541301#discussion_r3608564222
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -271,6 +291,13 @@ in
> [...]
>          Frigate configuration as a nix attribute set.
>  
> +        The configuration file served to Frigate is generated from this
> +        option and copied into place on every start of the service, so any
> +        change made through Frigate's admin UI (the config editor and the
> +        per-camera Detect / Motion / Record toggles), the config API, or
> +        MQTT config updates is overwritten on the next start. Declare all
> +        desired configuration here rather than editing it at runtime.

We should instruct the user that they can make changes in the webui that ultimately need to be persisted into the NixOS configuration before restarting Frigate. Also, I don't think we should try to create an exhaustive list of what is affected.

This is helpful, because the webui offers interactive things like configuring bounding boxes on live camera feeds that would be difficult to create manually.


```suggestion
        The configuration file served to Frigate is generated from this
        option and copied into {file}`/run/frigate/frigate.yml` each time
        `frigate.service` starts. Any runtime configuration changes made through
        Frigate's Web UI are discarded on the next start.

        Runtime editing can still be useful for interactively developing a
        configuration, for example, drawing bounding boxes or masks in the
        Web UI, but any changes you want to keep must be copied back into
        `{option}`services.frigate.settings` before restarting Frigate. 
```
