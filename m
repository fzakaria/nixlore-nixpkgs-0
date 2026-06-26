From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/parsedmarc: fixup for new dovecot module
Date: Fri, 26 Jun 2026 03:40:38 +0000
Message-ID: <510546.rc3479000379@nixpkgs.nixlore.dev>
In-Reply-To: <510546.patch.224f892fc2d2@nixpkgs.nixlore.dev>
References: <510546@nixpkgs.nixlore.dev> <510546.patch.224f892fc2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510546#discussion_r3479000379
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/parsedmarc/default.nix b/nixos/tests/parsedmarc/default.nix
> @@ -175,10 +175,17 @@ in
> [...]
> +                dovecot_config_version = "2.4.3";
> +                dovecot_storage_version = config.services.dovecot2.package.version;
> +                protocols.imap = true;
> +                mail_driver = "maildir";
> +                mail_path = "${config.services.postfix.settings.main.mail_spool_directory}/%{user}";
> +                ssl_server_ca_file = "${certs.ca.cert}";
> +                ssl_server_cert_file = "${certs.${mailDomain}.cert}";
> +                ssl_server_key_file = "${certs.${mailDomain}.key}";

```suggestion
                ssl_server_ca_file = certs.ca.cert;
                ssl_server_cert_file = certs.${mailDomain}.cert;
                ssl_server_key_file = certs.${mailDomain}.key;
```
