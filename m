From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Sun, 19 Jul 2026 00:35:49 +0000
Message-ID: <445238.rc3609500017@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r3609500017
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,270 @@
> [...]
> +            type = types.str;
> +            default = "http://127.0.0.1:7700";
> +            description = "IP or address on which meilisearch is available, incl. schema and port";
> +          };
> +        };
> +      };
> +
> +      settings = {

I'm not a big fan of how we're handling settings here 🤔 
We're not really following [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) since this doesn't allow for extensibility (there are a bunch of options that are not configurable rn, e.g., `POCKETBASE_SMTP_ENABLED`).

I think we should be using something like `environment.PUBLIC_DISABLE_SIGNUP` for example.

There are also [some settings that are not environment variables](https://wanderer.to/run/backend-configuration/), but I haven't checked where they are stored and if we can set them declaratively.
