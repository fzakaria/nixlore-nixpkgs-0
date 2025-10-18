From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-tailscale-exporter: init at 0.2.5
Date: Sat, 18 Oct 2025 09:59:38 +0000
Message-ID: <453075.rc2441978244@nixpkgs.nixlore.dev>
In-Reply-To: <453075.rc2441529685@nixpkgs.nixlore.dev>
References: <453075@nixpkgs.nixlore.dev> <453075.rc2441529685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453075#discussion_r2441978244
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix b/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    hash = "sha256-6iQtGfQsXVmwFaSA7B1AG+kbtSyKVWFbEld1lMb0DnE=";
> +  };
> +
> +  patches = [
> +    # This patch prevents the exporter from exiting immediately upon
> +    # startup when no credentials are provided, which is useful for
> +    # testing the NixOS module.
> +    ./allow-running-without-credentials.patch

Fixed. This is indeed a good improvement :+1: I had initially wanted to do this myself but was lazy to figure out the pieces to do this. In the end I think I found a good way. Let me know what you think.
