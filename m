From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Tue, 06 Oct 2026 18:14:15 +0000
Message-ID: <566282.rc4198893942@nixpkgs.nixlore.dev>
In-Reply-To: <566282.rc4092833509@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.rc4092833509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4198893942
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
> @@ -421,7 +443,15 @@ in
>  
>      services.dovecot2 = lib.mkIf cfg.provision.localMail.enable {
>        enable = true;
> -      protocols = [ "imap" ];
> +      enablePAM = true;

Probably not, at least not entirely. The idea is that the module sets up dovecot and configures parsedmarc with login details, automatically setting a password on start, etc. I don't think adapting to configuration changed outside of the module is within scope. If you want to manually configure dovecot, you probably shouldn't enable automatic provisioning (it's turned off by default).

I guess what could be done is switching to using another user database instead, but it seems of limited use to me and doesn't really address your concern properly.
