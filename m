From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Sun, 26 Apr 2026 09:32:22 +0000
Message-ID: <506168.rc3143279639@nixpkgs.nixlore.dev>
In-Reply-To: <506168.patch.dc803177bcb6@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev> <506168.patch.dc803177bcb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168#discussion_r3143279639
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -176,6 +184,36 @@ in
> [...]
> +        requires = [ "bluetooth.service" ];
> +        wantedBy = [ "bluetooth.target" ];
> +        path = [ package ];
> +        serviceConfig = {
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +          StateDirectory = "bluetooth";
> +          ExecStart = pkgs.writeShellScript "bluetooth-power-restore" ''

I think it's better to use `script =` and `preStop =` instead of directly using `pkgs.writeShellScript` with `ExecStart/ExecStop`. The result is identical but these are checked with shellcheck if `systemd.enableStrictShellChecks`.
