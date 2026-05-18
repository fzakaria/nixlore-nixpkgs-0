From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: allow disabling entirely
Date: Mon, 18 May 2026 16:10:06 +0000
Message-ID: <512541.rc3260372193@nixpkgs.nixlore.dev>
In-Reply-To: <512541.rc3127328261@nixpkgs.nixlore.dev>
References: <512541@nixpkgs.nixlore.dev> <512541.rc3127328261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512541#discussion_r3260372193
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

There are many NixOS options that would screw up my system if I set them to a different value. Warnings are helpful if there are complex interactions between options. I don't think they should bother a user who is deliberately doing something out of the ordinary. It's not like someone's going to accidentally type `security.pam.enable = false`.

A better warning in my opinion would catch the case where one module has disabled PAM and another module is trying to set up PAM rules. I think that would require a lot more refactoring of `pam.nix`. But since disabling PAM is such an uncommon desire, I think it's an acceptable gap.

Another approach could be to explicitly set `security.pam.enable = true` in-tree whenever PAM is configured or needed. That way, if someone configures something like a desktop environment that requires PAM, they would get an eval error when setting `security.pam.enable = false` and they would have to use `mkForce`. Eventually, that might make it possible in theory to set the default value to `false` without impacting users.
