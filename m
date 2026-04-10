From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Fri, 10 Apr 2026 14:43:54 +0000
Message-ID: <500271.rc3064977741@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc3000082389@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc3000082389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3064977741
X-GitHub-Login: mweinelt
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

This still needs fixing. Reference `pkgs.dovecot` instead of `pkgs.dovecot_2_4`.
