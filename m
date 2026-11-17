From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Tue, 17 Nov 2026 18:21:43 +0000
Message-ID: <533770.rc4603903372@nixpkgs.nixlore.dev>
In-Reply-To: <533770.rc4600463116@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.rc4600463116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r4603903372
X-GitHub-Login: llakala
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

Do you mean changing the order? I believe it matters here because of `passthru` overlaying. We could make a change in the future that broke compat.
