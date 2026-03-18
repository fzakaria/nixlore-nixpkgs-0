From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 18 Mar 2026 08:48:51 +0000
Message-ID: <500271.rc2951832448@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2950790619@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2950790619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2951832448
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,224 +83,298 @@ let
> [...]
> +  );
> 
>    options.services.dovecot2 = {
>      enable = mkEnableOption "the dovecot 2.x POP3/IMAP server";
> 
> +    package = mkPackageOption pkgs "dovecot" { } // {
> +      default =
> +        if versionAtLeast config.system.stateVersion "26.05" then pkgs.dovecot else pkgs.dovecot_2_3;

Oh yeah ofc this is also only valid after the 2.4 PR was merged because otherwise there is no dovecot_2_3. It hasn't caused issues in the tests yet since the default stateVersion is 26.05...
