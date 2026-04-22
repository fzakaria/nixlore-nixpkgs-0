From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: allow disabling entirely
Date: Wed, 22 Apr 2026 22:59:10 +0000
Message-ID: <512541.rc3127328261@nixpkgs.nixlore.dev>
In-Reply-To: <512541.patch.2c636c761602@nixpkgs.nixlore.dev>
References: <512541@nixpkgs.nixlore.dev> <512541.patch.2c636c761602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512541#discussion_r3127328261
X-GitHub-Login: Majiir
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

I don't think this warning is necessary. Maybe there is a use case for disabling PAM outside of a container. I don't think we need to protect users against misconfiguration beyond what's in the option description.
