From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ratbagd: add extraDevices and verbose options, update libratbag and piper
Date: Thu, 18 Jun 2026 16:21:26 +0000
Message-ID: <533006.rc3437372047@nixpkgs.nixlore.dev>
In-Reply-To: <533006.patch.1ec254e32a39@nixpkgs.nixlore.dev>
References: <533006@nixpkgs.nixlore.dev> <533006.patch.1ec254e32a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533006#discussion_r3437372047
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/ratbagd.nix b/nixos/modules/services/hardware/ratbagd.nix
> @@ -27,5 +55,40 @@ in
> [...]
> +            .${cfg.verbose};
> +        in
> +        # If stdout is not a TTY, ratbagd logging is not line buffered, so if
> +        # it doesn't print a lot, you will never see anything. Run with
> +        # stdbuf as a workaround.
> +        [
> +          ""
> +          "${pkgs.coreutils}/bin/stdbuf -oL ${cfg.package}/bin/ratbagd ${arg}"

Submitted fix upstream, but we should keep this workaround for now https://github.com/libratbag/libratbag/pull/1861
