From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nixos/hardware.fw-fanctrl + package fw-fanctrl
Date: Wed, 24 Jun 2026 04:31:29 +0000
Message-ID: <526318.rc3464537819@nixpkgs.nixlore.dev>
In-Reply-To: <526318.rc3458721686@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev> <526318.rc3458721686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318#discussion_r3464537819
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -95,34 +130,43 @@ in
> [...]
>          after = [ "multi-user.target" ];
>          serviceConfig = {
>            Type = "simple";
>            Restart = "always";
> -          ExecStart = "${lib.getExe cfg.package} --output-format JSON run --config ${configFile} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
> -          ExecStopPost = "${lib.getExe cfg.ectoolPackage} autofanctrl";
> +          ExecStart = "${lib.getExe cfg.package} --output-format JSON run --config ${finalConfig} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
> +          ExecStopPost = "${lib.getExe cfg.frameworkToolPackage} autofanctrl";

done
