From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 25 Mar 2026 10:32:07 +0000
Message-ID: <500271.rc2987270801@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2974857057@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2974857057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2987270801
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -624,36 +564,56 @@ in
> [...]
> +          });
> +
> +          userdb = mkIf cfg.enablePAM (mkDefault {
> +            driver = "passwd";
> +          });
> +
> +          mail_plugins = mkDefault "$mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}";
> +

How do I do this best with two different sets of options? Only define the common ones between 2.3 and 2.4 as options? Define them but leave the unused ones null as necessary?
