From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: allow disabling entirely
Date: Mon, 18 May 2026 17:42:00 +0000
Message-ID: <512541.rc3260869851@nixpkgs.nixlore.dev>
In-Reply-To: <512541.rc3127328261@nixpkgs.nixlore.dev>
References: <512541@nixpkgs.nixlore.dev> <512541.rc3127328261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512541#discussion_r3260869851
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

and on top of that we have options to disable a bunch of things, many of which have no warning. i don't think anyone is going to write `security.pam.enable = false;` and not expect bad things to happen. but even if they do... this is the beauty of nixos, they can just rollback. we have the best tech out there, no worries :sunglasses:
