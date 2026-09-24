From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Thu, 24 Sep 2026 10:30:37 +0000
Message-ID: <566282.rc4092562685@nixpkgs.nixlore.dev>
In-Reply-To: <566282.rc4088277488@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.rc4088277488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4092562685
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
> @@ -424,7 +443,15 @@ in
>  
>      services.dovecot2 = lib.mkIf cfg.provision.localMail.enable {
>        enable = true;
> -      protocols = [ "imap" ];
> +      enablePAM = true;
> +      settings = {
> +        dovecot_config_version = lib.mkDefault "2.4.3";
> +        dovecot_storage_version = lib.mkDefault "2.4.3";

I agree that this is problematic, but I think it should be properly resolved in the dovecot module. It would make more sense for these default values to be set based on `stateVersion` imo.

This seems to be the recommended way to configure it right now, unfortunately. I guess it's only an issue if you have multiple modules setting different defaults and no value configured by the user.
