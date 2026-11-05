From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Thu, 05 Nov 2026 13:52:52 +0000
Message-ID: <552946.rc4481264900@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4481264900
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,335 @@
> [...]
> +
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = "postgres";
> +      };
> +
> +      script = ''
> +        export JELLYSTAT_DB_PASSWORD="$(${pkgs.coreutils}/bin/cat ${lib.escapeShellArg cfg.settings.database.passwordFile})"

another good chance to use `LoadCredentials` so that the file is mounted securely into the unit, more details: https://systemd.io/CREDENTIALS/, this will make hardening these units easier later so that they don't need/have full disk access.
