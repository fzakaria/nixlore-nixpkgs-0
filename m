From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant-matter-hub: init
Date: Sun, 26 Apr 2026 16:45:56 +0000
Message-ID: <513732.rc3143807227@nixpkgs.nixlore.dev>
In-Reply-To: <513732.patch.3128eb648bf6@nixpkgs.nixlore.dev>
References: <513732@nixpkgs.nixlore.dev> <513732.patch.3128eb648bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513732#discussion_r3143807227
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant-matter-hub.nix b/nixos/modules/services/home-automation/home-assistant-matter-hub.nix
> @@ -0,0 +1,100 @@
> [...]
> +            type = lib.types.externalPath;
> +            example = "/run/secrets/home-assistant-matter-hub-token";
> +            description = ''
> +              Path to a file containing a Home Assistant long-lived access token.
> +              The file is loaded as a systemd credential and read into
> +              `HAMH_HOME_ASSISTANT_ACCESS_TOKEN` at service start.
> +            '';
> +          };

I don't think there is any reason why this should be part of `settings`.
I would prefer moving it to `services.home-assistant-matter-hub`.
Also I think the name is a bit long, we could shorten it to just `accessToken`, or `accessTokenFile` to signal clearly that a file path is expected.
