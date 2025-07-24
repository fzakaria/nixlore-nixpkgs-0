From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 11:47:27 +0000
Message-ID: <427007.rc2228285149@nixpkgs.nixlore.dev>
In-Reply-To: <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2228285149
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube-runner.nix b/nixos/modules/services/web-apps/peertube-runner.nix
> @@ -0,0 +1,246 @@
> [...]
> +      after = [
> +        "network.target"
> +        (lib.mkIf config.services.peertube.enable "peertube.service")
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = env;
> +      path = [ pkgs.ffmpeg-headless ];

Would it make sense to have this configurable via an option as well? Unsure about the exact codecs that the possible workloads might want, and if they're hardcoded or user-configurable. Might not always be covered by what `ffmpeg-headless` defaults to: https://github.com/NixOS/nixpkgs/blob/92c2e04a475523e723c67ef872d8037379073681/pkgs/development/libraries/ffmpeg/generic.nix#L46-L168
