From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Mon, 27 Oct 2025 15:51:02 +0000
Message-ID: <454213.rc2466200618@nixpkgs.nixlore.dev>
In-Reply-To: <454213.patch.6661d2fcc798@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.patch.6661d2fcc798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2466200618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +      root = "${cfg.package}";
> +
> +      locations."/".extraConfig = ''
> +        try_files $uri $uri/ /index.html;
> +        add_header X-Frame-Options "SAMEORIGIN" always;
> +        add_header X-Content-Type-Options "nosniff" always;
> +        add_header X-XSS-Protection "1; mode=block" always;

```suggestion
```
We don't set that anymore really. see https://github.com/NixOS/nixpkgs/pull/449589/files
