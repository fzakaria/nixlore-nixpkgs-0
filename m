From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/ddccontrol: enable hardware.i2c and mention its group
Date: Fri, 31 Oct 2025 01:01:33 +0000
Message-ID: <457031.rc2479892055@nixpkgs.nixlore.dev>
In-Reply-To: <457031.patch.b6bf6a8ff36b@nixpkgs.nixlore.dev>
References: <457031@nixpkgs.nixlore.dev> <457031.patch.b6bf6a8ff36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457031#discussion_r2479892055
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/ddccontrol.nix b/nixos/modules/services/hardware/ddccontrol.nix
> @@ -10,31 +10,47 @@ let
> [...]
> +        ddccontrol for controlling displays.
> +
> +        This [enables `hardware.i2c`](#opt-hardware.i2c.enable), so note to add
> +        yourself to [`hardware.i2c.group`](#opt-hardware.i2c.group).
> +      '';
> +      package = lib.mkPackageOption pkgs "package with which to control brightness" {
> +        default = [ "ddccontrol" ];
> +        example = [ "ddcui" ];

this won't work - the `ddcui` package doesn't have any `dbus` or `systemd` services so i think this might just break the module if set?
