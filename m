From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 08 Sep 2025 11:59:33 +0000
Message-ID: <432529.rc2330027478@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2328714550@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2328714550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2330027478
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -479,6 +479,26 @@ in
> [...]
>  
> +    # I would prefer to have these in the "default" attr of the `services.stash.passwordFile` option
> +    # but I couldn't make it work.
> +    services.stash.passwordFile.input = mkIf (cfg.passwordFile != null) {
> +      owner = cfg.user;
> +      group = cfg.group;
> +      mode = "0400";
> +    };

so basically, the `config.foo != null` check here is nonsensical in that the assignment `config.foo.bar = lib.mkIf ...`, being syntactic sugar for `config.foo = { bar = lib.mkIf ...; }`, already invalidates the check, rendering it always true?

(i haven't so much considered the author's intent to think of fixes yet.)
