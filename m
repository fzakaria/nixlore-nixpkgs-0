From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Tue, 17 Nov 2026 13:49:29 +0000
Message-ID: <533770.rc4600463116@nixpkgs.nixlore.dev>
In-Reply-To: <533770.patch.42c975fc2dbd@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.patch.42c975fc2dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r4600463116
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -377,10 +377,104 @@ rec {
> [...]
> +            }
> +          else
> +            listToAttrs (
> +              map (name: {
> +                inherit name;
> +                value = mkOutput name;
> +              }) outputs
> +            )

Can we combine this with `all = map mkOutput outputs` and `outputName = head outputs` below?
