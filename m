From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Sun, 19 Jul 2026 00:15:50 +0000
Message-ID: <445238.rc3609470470@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r3609470470
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,270 @@
> [...]
> +                "https"
> +              else if lib.hasPrefix "http://" url then
> +                "http"
> +              else
> +                throw "pocketbase url must start with http:// or https://";
> +            host = lib.removePrefix "${scheme}://" url;
> +          in
> +          "${getExe cfg.package} serve --dir=\"${stateDir}\" --${scheme}=\"${host}\"";

```suggestion
          "${getExe cfg.package} serve --dir=${lib.escapeShellArg stateDir} --${scheme}=${lib.escapeShellArg host}";
```
