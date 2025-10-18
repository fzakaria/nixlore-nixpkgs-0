From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-tailscale-exporter: init at 0.2.5
Date: Sat, 18 Oct 2025 02:24:13 +0000
Message-ID: <453075.rc2441529685@nixpkgs.nixlore.dev>
In-Reply-To: <453075.patch.5a4698d5c787@nixpkgs.nixlore.dev>
References: <453075@nixpkgs.nixlore.dev> <453075.patch.5a4698d5c787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453075#discussion_r2441529685
X-GitHub-Login: dotlambda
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

We should probably only apply this inside the NixOS test.
