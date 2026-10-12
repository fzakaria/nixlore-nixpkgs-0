From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Mon, 12 Oct 2026 19:11:20 +0000
Message-ID: <566282.rc4251490170@nixpkgs.nixlore.dev>
In-Reply-To: <566282.patch.cbedd3507a22@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.patch.cbedd3507a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4251490170
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/parsedmarc/default.nix b/nixos/tests/parsedmarc/default.nix
> @@ -175,18 +173,25 @@ in
>  
>              services.dovecot2 = {
>                enable = true;
> -              protocols = [ "imap" ];
> -              sslCACert = "${certs.ca.cert}";
> -              sslServerCert = "${certs.${mailDomain}.cert}";
> -              sslServerKey = "${certs.${mailDomain}.key}";
> +              enablePAM = true;

There's still an enablePAM here but I'll let it fly since it's inside the test :^)
