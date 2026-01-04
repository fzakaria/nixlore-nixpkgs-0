From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Sun, 04 Jan 2026 21:29:51 +0000
Message-ID: <471330.rc2659940346@nixpkgs.nixlore.dev>
In-Reply-To: <471330.patch.41c383338e18@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev> <471330.patch.41c383338e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#discussion_r2659940346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -562,37 +572,64 @@ in
> [...]
> +                      "curve25519-sha256"
> +                      "curve25519-sha256@libssh.org"
> +                      "diffie-hellman-group-exchange-sha256"
> +                    ]
> +                  else
> +                    null;
> +                defaultText = ''
> +                  if cfg.enableRecommendedAlgorithms then

We need to use the long form of cfg here as otherwise eg: the search is quite hard to understand.
