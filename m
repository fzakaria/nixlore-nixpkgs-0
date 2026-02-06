From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 17:46:05 +0000
Message-ID: <485453.rc2775322870@nixpkgs.nixlore.dev>
In-Reply-To: <485453.patch.ab72ed6346c7@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.patch.ab72ed6346c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2775322870
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/secrets.nix b/lib/contracts/secrets.nix
> @@ -0,0 +1,104 @@
> [...]
> +          path = mkOption (
> +            {
> +              type = lib.types.path;
> +              description = ''
> +                Path to the file containing the secret generated out of band.
> +
> +                This path will exist after deploying to a target host,
> +                it is not available through the nix store.

Same here, "This path will exist after deploying to a target host" sounds like to large of a guarantee. I think we should constrain it to something like "will exist when the dependent units run".
