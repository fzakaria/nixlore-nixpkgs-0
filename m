From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 24 May 2026 19:58:24 +0000
Message-ID: <453557.rc3295223072@nixpkgs.nixlore.dev>
In-Reply-To: <453557.r4353324830@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.r4353324830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3295223072
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwaccess.nix b/nixos/modules/security/pwaccess.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.security.pwaccess;
> +in
> +{
> +  options.security.pwaccess.enable = lib.mkEnableOption "Use account-utils pwaccess sockets for user editing and pam";

This would produce the option description “Whether to enable Use account-utils pwaccess sockets for user editing and pam”. Since apparently `pwupdd` is used rather than `pwaccess` for user editing, how about:

```suggestion
  options.security.pwaccess.enable = lib.mkEnableOption "the account-utils implementation of Unix user authentication and management";
```

and renaming the module accordingly?
