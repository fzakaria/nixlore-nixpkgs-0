From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 17 Jan 2026 18:19:23 +0000
Message-ID: <446307.rc2701334728@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2701258657@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2701258657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2701334728
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -5,26 +5,51 @@
> [...]
> +      "services"
> +      "crowdsec"
> +      "localConfig"
> +    ] "Please move options from `services.crowdsec.localConfig` to `services.crowdsec.settings`.")
> +
> +    (lib.mkChangedOptionModule
> +      [ "services" "crowdsec" "enrollKeyFile" ]
> +      [ "services" "crowdsec" "settings" "console" "tokenFile" ]

Sounds reasonable. Thanks!
