From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: allow disabling entirely
Date: Mon, 18 May 2026 14:38:36 +0000
Message-ID: <512541.rc3259751246@nixpkgs.nixlore.dev>
In-Reply-To: <512541.rc3127328261@nixpkgs.nixlore.dev>
References: <512541@nixpkgs.nixlore.dev> <512541.rc3127328261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512541#discussion_r3259751246
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2463,200 +2474,207 @@ in
> [...]
> -      }
> -    ];
> +  config = lib.mkMerge [
> +    {
> +      warnings = lib.optional (
> +        !config.security.pam.enable && !config.boot.isContainer
> +      ) "PAM disabled but boot.isContainer is not set.";
> +    }

some people use nixos for embedded where pam might offer no value at all - i agree with @Majiir here, we don't need this warning.
