From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/parsedmarc: fixup for new dovecot module
Date: Fri, 26 Jun 2026 03:41:16 +0000
Message-ID: <510546.rc3479001882@nixpkgs.nixlore.dev>
In-Reply-To: <510546.patch.224f892fc2d2@nixpkgs.nixlore.dev>
References: <510546@nixpkgs.nixlore.dev> <510546.patch.224f892fc2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510546#discussion_r3479001882
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/parsedmarc/default.nix b/nixos/tests/parsedmarc/default.nix
> @@ -175,10 +175,17 @@ in
> [...]
>                enable = true;
> -              protocols = [ "imap" ];
> -              sslCACert = "${certs.ca.cert}";
> -              sslServerCert = "${certs.${mailDomain}.cert}";
> -              sslServerKey = "${certs.${mailDomain}.key}";
> +              enablePAM = true;
> +              settings = {
> +                dovecot_config_version = "2.4.3";

Does the test need to set this?
