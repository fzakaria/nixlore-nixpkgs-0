From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Fri, 08 May 2026 20:42:12 +0000
Message-ID: <441878.rc3211225283@nixpkgs.nixlore.dev>
In-Reply-To: <441878.rc3211195192@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.rc3211195192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r3211225283
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -679,6 +721,10 @@ in
>          assertion = !(cfg.lovelaceConfig != null && cfg.lovelaceConfigFile != null);
>          message = "Only one of `lovelaceConfig` or `lovelaceConfigFile` can be configured at the same time.";
>        }
> +      {
> +        assertion = cfg.themes != [ ] -> !(hasAttrByPath [ "frontend" "themes" ] (cfg.config or { }));
> +        message = "`services.home-assistant.themes` and `services.home-assistant.config.frontend.themes` cannot both be set. The module sets `frontend.themes` automatically when `themes` is non-empty.";

Done!
