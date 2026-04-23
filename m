From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: allow disabling entirely
Date: Thu, 23 Apr 2026 06:59:34 +0000
Message-ID: <512541.rc3128898657@nixpkgs.nixlore.dev>
In-Reply-To: <512541.rc3127328261@nixpkgs.nixlore.dev>
References: <512541@nixpkgs.nixlore.dev> <512541.rc3127328261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512541#discussion_r3128898657
X-GitHub-Login: sepointon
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

My logic is that it wasn't even a possibility before to have this misconfiguration and no-one seemed to mind it; the harm to the small number of clueful people who want !container && PAM disabled, who are just annoyed slightly by a warning that's not applicable, is likely outweighed by the hazard to the much larger number of people who definitely do want PAM, who would definitely want this warning.
