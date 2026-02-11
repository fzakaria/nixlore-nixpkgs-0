From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Wed, 11 Feb 2026 05:35:32 +0000
Message-ID: <488676.rc2791492732@nixpkgs.nixlore.dev>
In-Reply-To: <488676.patch.6d6bf79009c0@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev> <488676.patch.6d6bf79009c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#discussion_r2791492732
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -645,14 +788,24 @@ in
> [...]
> -          sieve_plugins = concatStringsSep " " cfg.sieve.plugins;
> -          sieve_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions);
> -          sieve_global_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.globalExtensions);
> -          sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
> -        }
> -        // sieveScriptSettings
> -        // imapSieveMailboxSettings
> +        if versionAtLeast cfg.package.version "2.4" then

2.3 ignores these options if sieve is not enabled, but 2.4 will read these and complain if dovecot_pigeonhole is not present.
