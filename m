From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 08 Dec 2026 20:31:16 +0000
Message-ID: <565770.rc4847289621@nixpkgs.nixlore.dev>
In-Reply-To: <565770.rc4846662552@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.rc4846662552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4847289621
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -357,30 +431,41 @@ in
> [...]
> -      restartTriggers = [
> -        fail2banConf
> -        jailConf
> -        pathsConf
> -      ];
> +      restartTriggers =
> +        let
> +          generatedFiles = etcEntries: map (entry: entry.source) (lib.attrValues etcEntries);

I think not, since `restartTriggers` requires a list of items, while `mapAttrs` produces an attribute set.
