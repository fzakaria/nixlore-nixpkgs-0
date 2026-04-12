From: "Blooym" <Blooym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porxie: init at 0.1.0, nixos/porxie: init
Date: Sun, 12 Apr 2026 16:59:02 +0000
Message-ID: <509305.rc3069792898@nixpkgs.nixlore.dev>
In-Reply-To: <509305.rc3069772987@nixpkgs.nixlore.dev>
References: <509305@nixpkgs.nixlore.dev> <509305.rc3069772987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509305#discussion_r3069792898
X-GitHub-Login: Blooym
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

This is enforced by the application itself but seeing this error would require looking at journalctl vs just having a build fail before its an issue
