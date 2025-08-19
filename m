From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] automatic-ripping-machine: init at 2.17.4
Date: Tue, 19 Aug 2025 11:52:09 +0000
Message-ID: <427952.rc2285007503@nixpkgs.nixlore.dev>
In-Reply-To: <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev> <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952#discussion_r2285007503
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/automatic-ripping-machine.nix b/nixos/modules/services/misc/automatic-ripping-machine.nix
> @@ -0,0 +1,139 @@
> [...]
> +      "d /home/arm/media/transcode 0755 arm arm"
> +      "d /home/arm/media/completed 0755 arm arm"
> +      "d /home/arm/media/raw 0755 arm arm"
> +      "d /home/arm/music 0755 arm arm"
> +      # Ensure config dir exists and is owned by arm
> +      "d /etc/arm 0775 arm arm"
> +      "d /etc/arm/config 0775 arm arm"
> +    ];

I'd say we should really not create dirs via systemd-tmpfiles. Rather the scripts should be configurable to use whatever existing dir. It's also IMO odd to require a separate (non-dynamic) user to handle this when systemd services + dynamic users exist.
