From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Fri, 17 Apr 2026 17:56:28 +0000
Message-ID: <509954.rc3102268222@nixpkgs.nixlore.dev>
In-Reply-To: <509954.rc3101585881@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.rc3101585881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3102268222
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,125 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "unpackerr";
> +        LogsDirectory = "unpackerr";
> +        EnvironmentFile = cfg.environmentFiles;
> +        ExecStartPre = "${pkgs.coreutils}/bin/install -Dm600 ${configFile} /var/lib/unpackerr/unpackerr.conf";

Can you confirm that tmpfiles rules are always re-evaluated after NixOS rebuild? From the small tests I did it seems that it *should* restart `systemd-tmpfiles-resetup.service` which to my knowledge does it, but I want to be sure. If tmpfiles aren't updated after rebuild unpackerr would use the old settings through the symlink or if the old settings get deleted from the Nix store the symlink would fail. I only know from previous experience that they update on boot.
