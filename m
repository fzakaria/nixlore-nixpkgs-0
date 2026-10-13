From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Tue, 13 Oct 2026 21:05:56 +0000
Message-ID: <438725.rc4264013735@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4264013735
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,215 @@
> [...]
> +      services.atlantis-restart = lib.mkIf (restartPaths != [ ]) {
> +        description = "Restart Atlantis";
> +        script = ''
> +          systemctl restart atlantis.service
> +        '';
> +        serviceConfig = {
> +          Type = "oneshot";
> +          Restart = "on-failure";

atlantis already has a restart policy, should we really restart the atlantis restarter if the atlantis restart fails to restart atlantis?
