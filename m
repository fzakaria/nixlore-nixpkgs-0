From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Thu, 23 Oct 2025 16:36:03 +0000
Message-ID: <454768.rc2455952847@nixpkgs.nixlore.dev>
In-Reply-To: <454768.patch.cc7882e92261@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.patch.cc7882e92261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2455952847
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/antec.nix b/nixos/modules/hardware/antec.nix
> @@ -0,0 +1,84 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ antec-flux-pro-pkg ];
> +    services.udev.packages = [ antec-flux-pro-pkg.udev ];
> +
> +    systemd.services.antec-flux-pro-display = {
> +      unitConfig = {
> +        Description = "Antec Flux Pro Display Service";
> +        StartLimitIntervalSec = "5";

I don't think this does what you intended. With both a sleep of 5 and a restart sec of 5, this makes sure that if the service fails, it's allowed to keep restarting forever, which is probably a bad thing.
