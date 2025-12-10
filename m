From: "AmethystNightshade" <AmethystNightshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 10 Dec 2025 12:38:37 +0000
Message-ID: <446307.rc2606508102@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2606093442@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2606093442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2606508102
X-GitHub-Login: AmethystNightshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -524,123 +495,137 @@ in
> [...]
> +                && builtins.hasAttr "credentials_path" cfg.settings.general.api.server.online_client
> +              ;
> +            in
> +            usesHub && onlineApiCredentialsAreSet;
> +          message = "`cfg.settings.general.api.server.online_client.credentials_path` needs to set.";
> +        }
> +      ];
> +

in this assertion code  `usesHub = cfg.settings.hub != { };` is whats broken, and currently needs to be `usesHub = config.services.crowdsec.settings.hub != { };`

the other fix would be to find why [this](https://github.com/TornaxO7/nixpkgs/blob/d0c260385dfa332d4e566a6e972149d7269f9d09/nixos/modules/services/security/crowdsec.nix#L471) is not working in the assertion code. im guessing because its declared inside let in the `let … in …` code, but it could be some other reason
