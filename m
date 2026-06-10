From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Wed, 10 Jun 2026 08:11:22 +0000
Message-ID: <530006.rc3386580356@nixpkgs.nixlore.dev>
In-Reply-To: <530006.patch.adda96b74915@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.patch.adda96b74915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3386580356
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/fingerprint/default.nix b/nixos/modules/hardware/facter/fingerprint/default.nix
> @@ -31,7 +31,11 @@ in
> [...]
> -  config.services.fprintd.enable = lib.mkIf config.hardware.facter.detected.fingerprint.enable (
> -    lib.mkDefault true
> -  );
> +  config = lib.mkIf config.hardware.facter.detected.fingerprint.enable {
> +    services.fprintd.enable = lib.mkDefault true;
> +
> +    hardware.facter.changes = {
> +      "services.fprintd.enable".fingerprint = true;

What happens if

- I forget to register my changes in `hardware.facter.changes`? 
- Somebody changes the `services.fprintd.enable = lib.mkDefault true;` to lets say `services.foo` but forgets to update the path in `hardware.facter.changes` ?
