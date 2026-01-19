From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 10:23:06 +0000
Message-ID: <481484.rc2704142263@nixpkgs.nixlore.dev>
In-Reply-To: <481484.patch.f82ffafa51cc@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev> <481484.patch.f82ffafa51cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#discussion_r2704142263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -70,11 +77,11 @@ in
> [...]
> -      "resolved"
> -      "extraConfig"
> -    ] "Use services.resolved.settings instead")
> +    {
> +      warnings = optional (
> +        cfg.extraConfig != ""
> +      ) "services.resolved.extraConfig is deprecated; use services.resolved.settings.Resolve";
> +    }

warnings go into config
