From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Thu, 09 Oct 2025 04:44:10 +0000
Message-ID: <446033.rc2415554942@nixpkgs.nixlore.dev>
In-Reply-To: <446033.patch.7e5920bcf3b7@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev> <446033.patch.7e5920bcf3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#discussion_r2415554942
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tsidp.nix b/nixos/modules/services/security/tsidp.nix
> @@ -0,0 +1,245 @@
> [...]
> +          StateDirectory = "tsidp";
> +          WorkingDirectory = "/var/lib/tsidp";
> +          ReadWritePaths = mkIf (cfg.settings.useLocalTailscaled) [
> +            "/var/run/tailscale"
> +            "/var/lib/tailscale"
> +          ];
> +          BindPaths = mkIf (cfg.settings.useLocalTailscaled) [
> +            "/var/run/tailscale:/var/run/tailscale"

This one doesn't make much sense to me. Is there a reason we are bindmounting it on top of itself? Is `/var/run` invisible to the service to to one of the hardening options below?
