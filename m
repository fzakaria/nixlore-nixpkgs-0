From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/smartd: harden, add nixos tests
Date: Wed, 23 Sep 2026 19:17:17 +0000
Message-ID: <550343.rc4086322792@nixpkgs.nixlore.dev>
In-Reply-To: <550343.patch.3589e37706a0@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev> <550343.patch.3589e37706a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343#discussion_r4086322792
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -6,292 +6,366 @@
> [...]
> +                ${lib.concatMapStringsSep "\n" (d: "${d.device} ${d.options}") cfg.devices}
> +
> +                ${lib.optionalString cfg.autodetect "DEVICESCAN ${notifyOpts}${cfg.defaults.autodetected}"}
> +              '';
> +            in
> +            "${pkgs.smartmontools}/sbin/smartd ${lib.concatStringsSep " " cfg.extraOptions} --no-fork --configfile=${smartdConf}";
> +
> +          StateDirectory = "smartd";

Since persistence has to be enabled manually with `--savestates=/var/lib/smartd/` I think it would make sense to have an option for it instead of letting users discover the existing state directory on their own.
In this case the associated test should be updated.
