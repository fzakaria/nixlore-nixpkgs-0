From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: hotfix config defaults for sieve-less setups
Date: Mon, 13 Apr 2026 23:57:07 +0000
Message-ID: <509558.rc3076432673@nixpkgs.nixlore.dev>
In-Reply-To: <509558.rc3073178942@nixpkgs.nixlore.dev>
References: <509558@nixpkgs.nixlore.dev> <509558.rc3073178942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509558#discussion_r3076432673
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -163,6 +163,9 @@ let
>      );
>  
>    isPre24 = versionOlder cfg.package.version "2.4";
> +
> +  # HACK: We can not auto-add the default for sieve_script_bin_path unless we have the pigeonhole plugin loaded. Solve this in a better way in the future

Yeah, agreed. That's what I was thinking could improve this if nothing else.
