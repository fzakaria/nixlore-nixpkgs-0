From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 19:36:16 +0000
Message-ID: <485453.rc2775709498@nixpkgs.nixlore.dev>
In-Reply-To: <485453.rc2775322870@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.rc2775322870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2775709498
X-GitHub-Login: ibizaman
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

Actually, I think we should be more generic. Maybe something that doesn't use systemd units depend on the secret. This should probably list a series of commands.

Or could this be a good use case for overriding contracts? There could be a plain contract without this option, another one for systemd units and another one with a list of commands to run?
