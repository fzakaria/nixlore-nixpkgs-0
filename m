From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Fri, 27 Mar 2026 10:05:31 +0000
Message-ID: <500271.rc3000082389@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3000082389
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +83,656 @@ let
> [...]
> -    enablePop3 = mkEnableOption "starting the POP3 listener (when Dovecot is enabled)";
> -
> -    enableImap = mkEnableOption "starting the IMAP listener (when Dovecot is enabled)" // {
> -      default = true;
> +    package = mkPackageOption pkgs "dovecot" { } // {
> +      default =
> +        if versionAtLeast config.system.stateVersion "26.05" then pkgs.dovecot_2_4 else pkgs.dovecot_2_3;
> +      defaultText = lib.literalExpression ''if versionAtLeast config.system.stateVersion "26.05" then pkgs.dovecot_2_4 else pkgs.dovecot_2_3'';

```suggestion
      default =
        if versionAtLeast config.system.stateVersion "26.05" then pkgs.dovecot else pkgs.dovecot_2_3;
      defaultText = lib.literalExpression ''
      	if versionAtLeast config.system.stateVersion "26.05" then pkgs.dovecot else pkgs.dovecot_2_3
      '';
```
