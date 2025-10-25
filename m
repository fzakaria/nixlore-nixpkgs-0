From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adjustor: init at 3.11.8
Date: Sat, 25 Oct 2025 12:11:38 +0000
Message-ID: <453542.rc2462743687@nixpkgs.nixlore.dev>
In-Reply-To: <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
References: <453542@nixpkgs.nixlore.dev> <453542.patch.0731872d157c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453542#discussion_r2462743687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -26,35 +38,48 @@ in
> [...]
> -    environment.systemPackages = [
> -      cfg.package
> -    ]
> -    ++ lib.optional cfg.ui.enable cfg.ui.package;
> -    services.udev.packages = [ cfg.package ];
> -    systemd.packages = [ cfg.package ];
> +  config =
> +    let

We usually put such things into a let in before config and options
