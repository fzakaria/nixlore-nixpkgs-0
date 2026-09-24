From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Thu, 24 Sep 2026 08:38:36 +0000
Message-ID: <566282.rc4091573543@nixpkgs.nixlore.dev>
In-Reply-To: <566282.rc4089138281@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.rc4089138281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4091573543
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/parsedmarc/default.nix b/nixos/tests/parsedmarc/default.nix
> @@ -175,18 +174,25 @@ in
> [...]
> +                dovecot_storage_version = lib.mkDefault "2.4.3";
> +                protocols.imap = true;
> +                mail_driver = lib.mkDefault "maildir";
> +                mail_path = lib.mkDefault "${nodes.mail.services.postfix.settings.main.mail_spool_directory}/%{user}";
> +                ssl_server_ca_file = certs.ca.cert;
> +                ssl_server_cert_file = certs.${mailDomain}.cert;
> +                ssl_server_key_file = certs.${mailDomain}.key;
> +              };

This test runs an external mail server, i.e. running with `provision.localMail = false`. That node is the external mail server and doesn't use the parsedmarc module.
