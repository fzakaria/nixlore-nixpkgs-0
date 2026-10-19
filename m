From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Mon, 19 Oct 2026 16:36:18 +0000
Message-ID: <438725.rc4316325995@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4316325995
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,228 @@
> [...]
> +        description = "Atlantis Terraform Pull Request Automation Service";
> +        after = [ "network.target" ];
> +        wants = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        path = [
> +          pkgs.git
> +          pkgs.bash
> +        ]

Do you think we should add `pkgs.conftest` to support https://www.runatlantis.io/docs/policy-checking.html? or should we make users add that to `extraPackages`?
