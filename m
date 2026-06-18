From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 18 Jun 2026 11:35:05 +0000
Message-ID: <527821.rc3435437494@nixpkgs.nixlore.dev>
In-Reply-To: <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3435437494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iocaine.nix b/nixos/tests/iocaine.nix
> @@ -0,0 +1,89 @@
> [...]
> +    reverse_proxy_integration.wait_for_unit("iocaine.service")
> +    reverse_proxy_integration.wait_for_unit("caddy.service")
> +    reverse_proxy_integration.wait_for_unit("nginx.service")
> +    reverse_proxy_integration.stop_job("nginx")
> +    reverse_proxy_integration.stop_job("caddy")
> +    reverse_proxy_integration.stop_job("iocaine")
> +    reverse_proxy_integration.start_job("nginx")
> +    reverse_proxy_integration.succeed("systemctl is-active iocaine.service")

Is this testing if systems unit is restarting if it is manually stopped?
