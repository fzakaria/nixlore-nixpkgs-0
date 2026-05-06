From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passless: init at 0.11.2
Date: Wed, 06 May 2026 12:32:25 +0000
Message-ID: <516879.rc3195414552@nixpkgs.nixlore.dev>
In-Reply-To: <516879.rc3189913555@nixpkgs.nixlore.dev>
References: <516879@nixpkgs.nixlore.dev> <516879.rc3189913555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516879#discussion_r3195414552
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/passless.nix b/nixos/modules/programs/passless.nix
> @@ -0,0 +1,74 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe pkgs.passless} --config-path ${settingsFile}";
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        # Security hardening
> +        # The application already handles its own memory locking and core dump prevention
> +        # but we can add additional systemd protections

I added some settings that were suggested by shh.
