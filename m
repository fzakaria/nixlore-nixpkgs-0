From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add input peripheral detection
Date: Mon, 01 Dec 2025 12:21:14 +0000
Message-ID: <463457.rc2576862982@nixpkgs.nixlore.dev>
In-Reply-To: <463457.patch.8b9171eed79a@nixpkgs.nixlore.dev>
References: <463457@nixpkgs.nixlore.dev> <463457.patch.8b9171eed79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463457#discussion_r2576862982
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/fingerprint/default.nix b/nixos/modules/hardware/facter/fingerprint/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +in
> +{
> +  options.hardware.facter.detected.fingerprint.enable = lib.mkEnableOption "Fingerprint devices" // {
> +    default =
> +      isSupported (config.hardware.facter.report.hardware.unknown or [ ])
> +      || isSupported (config.hardware.facter.report.hardware.fingerprint or [ ])
> +      || isSupported (config.hardware.facter.report.hardware.usb or [ ]);
> +    defaultText = "hardware dependent";

Can you improve the `defaultText` to be more specific?
