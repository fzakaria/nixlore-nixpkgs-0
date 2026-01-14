From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tailscale-services: init Tailscale Service configuration module
Date: Wed, 14 Jan 2026 07:06:59 +0000
Message-ID: <465512.rc2689209971@nixpkgs.nixlore.dev>
In-Reply-To: <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev> <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512#discussion_r2689209971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-services.nix b/nixos/modules/services/networking/tailscale-services.nix
> @@ -0,0 +1,292 @@
> [...]
> +        if [ $wait_attempt -eq $max_wait_attempts ]; then
> +          echo "Timeout waiting for tailscaled to be ready after $max_wait_attempts attempts."
> +          exit 1
> +        fi
> +
> +        # Exponential backoff: 2^(attempt-1) seconds, capped at 16 seconds
> +        delay=$((2 ** ($wait_attempt - 1)))
> +        if [ $delay -gt 16 ]; then

note: it is kinda pointless to use posix sh syntax here when we always use bash and even use bash syntax above.
