From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Thu, 23 Oct 2025 16:32:28 +0000
Message-ID: <454768.rc2455935392@nixpkgs.nixlore.dev>
In-Reply-To: <454768.patch.cc7882e92261@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.patch.cc7882e92261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2455935392
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/antec.nix b/nixos/modules/hardware/antec.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ antec-flux-pro-pkg ];
> +    services.udev.packages = [ antec-flux-pro-pkg.udev ];
> +
> +    systemd.services.antec-flux-pro-display = {
> +      unitConfig = {
> +        Description = "Antec Flux Pro Display Service";

It would be nice if this could have a better description for this. Is there a good way to describe what this service is responsible for doing functionally in few words?

See https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Description=
