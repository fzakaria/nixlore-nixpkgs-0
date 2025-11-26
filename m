From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Wed, 26 Nov 2025 17:03:07 +0000
Message-ID: <458884.rc2565796377@nixpkgs.nixlore.dev>
In-Reply-To: <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2565796377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.md b/nixos/modules/services/networking/nextcloud-spreed-signaling.md
> @@ -0,0 +1,71 @@
> [...]
> +      forceSSL = true;
> +      locations."/".proxyPass = "http://127.0.0.1:8080";
> +      locations."/spreed" = {
> +        proxyPass = "http://127.0.0.1:8080/spreed";
> +        extraConfig = ''
> +          proxy_set_header Upgrade $http_upgrade;
> +          proxy_set_header Connection "Upgrade";
> +        '';

Is this not proxyWebsockets?
