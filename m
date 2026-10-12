From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Mon, 12 Oct 2026 15:40:04 +0000
Message-ID: <566282.rc4249824218@nixpkgs.nixlore.dev>
In-Reply-To: <566282.rc4092833509@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.rc4092833509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4249824218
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

I found an even easier solution: it turns out parsedmarc can work with maildirs directly, so I got rid of dovecot altogether instead.
