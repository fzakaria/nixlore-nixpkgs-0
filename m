From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Thu, 24 Sep 2026 11:02:39 +0000
Message-ID: <566282.rc4092833509@nixpkgs.nixlore.dev>
In-Reply-To: <566282.patch.cbedd3507a22@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.patch.cbedd3507a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4092833509
X-GitHub-Login: dblsaiko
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

Is it possible to make this agnostic to which user database is used here? We wanted to discourage the use of PAM in favor of non-system user databases such as passwd-file and this module inadvertently turning it on when another user database might already be configured doesn't sit right with me.
