From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Thu, 23 Oct 2025 14:29:35 +0000
Message-ID: <454213.rc2455349947@nixpkgs.nixlore.dev>
In-Reply-To: <454213.rc2454874727@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.rc2454874727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2455349947
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,83 @@
> [...]
> +      root = "${cfg.package}";
> +
> +      locations."/".extraConfig = ''
> +        try_files $uri $uri/ /index.html;
> +        add_header X-Frame-Options "SAMEORIGIN" always;
> +        add_header X-Content-Type-Options "nosniff" always;
> +        add_header X-XSS-Protection "1; mode=block" always;
> +      '';

I though about it but decided against it because doing so would also impact other nginx configs on the same machine. It's not required for this service/module to work, so I'd rather not introduce defaults that might silently break/change other things without warning.
