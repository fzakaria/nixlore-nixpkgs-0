From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Wed, 07 Jan 2026 09:32:27 +0000
Message-ID: <471330.rc2667694698@nixpkgs.nixlore.dev>
In-Reply-To: <471330.rc2659940346@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev> <471330.rc2659940346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#discussion_r2667694698
X-GitHub-Login: tomfitzhenry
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

Oh, I should fix this throughout the PR. Re-opening.
