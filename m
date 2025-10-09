From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash-clipboard: init at 0.4.0; init module
Date: Thu, 09 Oct 2025 16:08:07 +0000
Message-ID: <438722.rc2417267871@nixpkgs.nixlore.dev>
In-Reply-To: <438722.patch.559fff38d00f@nixpkgs.nixlore.dev>
References: <438722@nixpkgs.nixlore.dev> <438722.patch.559fff38d00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438722#discussion_r2417267871
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash-clipboard.nix b/nixos/modules/services/misc/stash-clipboard.nix
> @@ -0,0 +1,75 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    systemd = {
> +      packages = [ cfg.package ];

```suggestion
```

This does nothing because the package doesn't provide a systemd service.
And if you were to use the upstream service (https://github.com/NotAShelf/stash/blob/main/vendor/stash.service) that would in turn require extra effort to override here.
