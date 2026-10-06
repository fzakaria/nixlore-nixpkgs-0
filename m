From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Tue, 06 Oct 2026 23:19:37 +0000
Message-ID: <566282.rc4201347083@nixpkgs.nixlore.dev>
In-Reply-To: <566282.rc4092833509@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.rc4092833509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4201347083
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

Actually, if you just need to add a mail account you could have this module create a passwd file database containing one user and add it to Dovecot. It supports multiple user and password databases, so it shouldn’t conflict with anything added elsewhere. That would be a super clean solution IMO. There’s some info about that here: https://doc.dovecot.org/2.4.5/core/config/auth/databases/passwd_file.html
