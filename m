From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Wed, 23 Sep 2026 23:23:59 +0000
Message-ID: <566282.rc4088277488@nixpkgs.nixlore.dev>
In-Reply-To: <566282.patch.cbedd3507a22@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.patch.cbedd3507a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4088277488
X-GitHub-Login: NickCao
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

I'm a bit worried that if multiple module sets this (and the user does not explicitly override), that would cause a confusing conflict?
