From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etesync-dav: Declarative options
Date: Thu, 26 Feb 2026 19:35:40 +0000
Message-ID: <450932.rc2860934098@nixpkgs.nixlore.dev>
In-Reply-To: <450932.patch.ae6371d0bed0@nixpkgs.nixlore.dev>
References: <450932@nixpkgs.nixlore.dev> <450932.patch.ae6371d0bed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450932#discussion_r2860934098
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
> @@ -64,26 +79,26 @@ in
> [...]
> -        ExecStart = "${pkgs.etesync-dav}/bin/etesync-dav";
> +        StateDirectory = (lib.strings.removePrefix "/var/lib/" cfg.dataDir);
> +        ExecStart = "${cfg.package}/bin/etesync-dav";
>          ExecStartPre = lib.mkIf (cfg.sslCertificate != null || cfg.sslCertificateKey != null) (
>            pkgs.writers.writeBash "etesync-dav-copy-keys" ''
>              ${lib.optionalString (cfg.sslCertificate != null) ''
> -              cp ${toString cfg.sslCertificate} $STATE_DIRECTORY/etesync.crt
> +              cp ${toString cfg.sslCertificate} ${cfg.dataDir}/etesync.crt

Why are we using the module option here? $STATE_DIRECTORY seems completely fine
