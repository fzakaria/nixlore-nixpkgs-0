From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adjustor: init at 3.11.8
Date: Tue, 21 Oct 2025 17:27:37 +0000
Message-ID: <453542.rc2449140574@nixpkgs.nixlore.dev>
In-Reply-To: <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
References: <453542@nixpkgs.nixlore.dev> <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453542#discussion_r2449140574
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -26,35 +38,48 @@ in
> [...]
> +      hhdPackage = cfg.package.override {
> +        withAdjustor = cfg.adjustor.enable;
> +        adjustor = cfg.adjustor.package;
> +      };
> +    in
> +    mkIf cfg.enable {
> +      services.handheld-daemon.ui.enable = mkDefault true;
> +      services.handheld-daemon.adjustor.loadAcpiCallModule = mkDefault cfg.adjustor.enable;

I don't think this is something that we should allow to be turned off, since it's needed for adjustor to work on most devices (see https://github.com/hhd-dev/adjustor?tab=readme-ov-file#tdp-control)
