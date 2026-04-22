From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kmscon: 9.3.3 -> 9.3.4, nixos/kmscon: remove dependency on agetty
Date: Wed, 22 Apr 2026 14:01:37 +0000
Message-ID: <508807.rc3124495985@nixpkgs.nixlore.dev>
In-Reply-To: <508807.patch.54f2c962004d@nixpkgs.nixlore.dev>
References: <508807@nixpkgs.nixlore.dev> <508807.patch.54f2c962004d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508807#discussion_r3124495985
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -25,50 +25,29 @@ let
> [...]
> -
> -  loginScript = pkgs.writers.writeDash "kmscon-login" ''
> -    kms_tty=
> -    active_tty_file=/sys/class/tty/tty0/active
> -    if [ -f "$active_tty_file" ]; then
> -      read -r kms_tty < "$active_tty_file"
> -    fi
> +    "${toString gettyCfg.loginProgram} ${baseLoginOptions} ${lib.optionalString enableAutologin "-f -- ${gettyCfg.autologinUser}"}";

```suggestion
    "${gettyCfg.loginProgram} ${baseLoginOptions}${lib.optionalString enableAutologin " -f -- ${gettyCfg.autologinUser}"}";
```
