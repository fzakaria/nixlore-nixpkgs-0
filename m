From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: warn if wrappers are disabled and wrappers are defined
Date: Thu, 21 May 2026 00:07:59 +0000
Message-ID: <519464.rc3277866398@nixpkgs.nixlore.dev>
In-Reply-To: <519464.patch.a881ed82b632@nixpkgs.nixlore.dev>
References: <519464@nixpkgs.nixlore.dev> <519464.patch.a881ed82b632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519464#discussion_r3277866398
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -245,134 +245,156 @@ in
> [...]
> +            );
> +          message = ''
> +            security.enableWrappers is disabled but normal users are defined
> +            (${
> +              lib.concatStringsSep ", " (
> +                lib.mapAttrsToList (n: _: n) (lib.filterAttrs (_: u: u.isNormalUser) config.users.users)
> +              )
> +            }). Without SUID wrappers, users cannot login. Either enable wrappers or remove all normal user accounts.

So the one thing I was hoping for someone to verify is if this is actually true. AFAICT the only PAM wrapper thing is `unix_chkpwd`, which suggests it's only for `pam_unix.so`? So would it possibly mean that a display manager autologin user can be `isNormalUser` and use the computer normally without `unix_chkpwd`?

cc @Majiir for pam stuff
