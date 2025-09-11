From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Thu, 11 Sep 2025 22:42:41 +0000
Message-ID: <440251.rc2342486226@nixpkgs.nixlore.dev>
In-Reply-To: <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.patch.0509fb6f9764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342486226
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -166,8 +282,63 @@ in
> [...]
> +            ];
> +            wantedBy = [ "multi-user.target" ];
> +            serviceConfig = {
> +              Type = "oneshot";
> +              RemainAfterExit = true;
> +              ExecStart = pkgs.writeShellScript "tpm2-udev-trigger.sh" ''
> +                stateDir=/var/lib/tpm2-udev-trigger
> +                mkdir -p $stateDir

Is it important that this directory live a long time? Should it be related to any of the other directories?
