From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 17:44:31 +0000
Message-ID: <485453.rc2775317597@nixpkgs.nixlore.dev>
In-Reply-To: <485453.patch.ab72ed6346c7@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.patch.ab72ed6346c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2775317597
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/secrets.nix b/lib/contracts/secrets.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +          restartUnits = mkOption {
> +            description = ''
> +              Systemd units to restart after the secret is updated.
> +            '';
> +            type = listOf str;
> +            default = restartUnits;
> +          };

I have a custom secrets solution, and it only decrypts secrets when the unit using them is actually running, so "restart" doesn't really make sense in that context.  
I'd propose a more generic name like "dependentUnits" or something along those lines.
