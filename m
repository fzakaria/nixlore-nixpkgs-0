From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Fri, 03 Jul 2026 00:04:10 +0000
Message-ID: <527821.rc3516705836@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435437494@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435437494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516705836
X-GitHub-Login: imnotpoz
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

this tests whether launching either caddy and iocaine (based on which one is enabled) also launches iocaine
