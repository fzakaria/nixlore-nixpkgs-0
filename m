From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porxie: init at 0.1.0, nixos/porxie: init
Date: Sun, 12 Apr 2026 16:51:19 +0000
Message-ID: <509305.rc3069772987@nixpkgs.nixlore.dev>
In-Reply-To: <509305.patch.612363033c4f@nixpkgs.nixlore.dev>
References: <509305@nixpkgs.nixlore.dev> <509305.patch.612363033c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509305#discussion_r3069772987
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/porxie.nix b/nixos/modules/services/networking/porxie.nix
> @@ -0,0 +1,314 @@
> [...]
> +    assertions = [
> +      {
> +        assertion =
> +          (cfg.settings.PORXIE_POLICY_REQUEST_HEADERS != null || cfg.settings.PORXIE_POLICY_FAIL_OPEN != null)
> +          -> cfg.settings.PORXIE_POLICY_URL != null;
> +        message = "services.porxie: PORXIE_POLICY_URL must be set when using any other policy options";
> +      }
> +    ];

usually i'd say its up to upstream to handle these issues. but i suppose theres no harm in having it here
