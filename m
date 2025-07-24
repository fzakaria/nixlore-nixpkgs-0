From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 22:13:18 +0000
Message-ID: <427007.rc2229683037@nixpkgs.nixlore.dev>
In-Reply-To: <427007.rc2228285149@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.rc2228285149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2229683037
X-GitHub-Login: JuneStepp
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

This is the same as what `services.peertube` does.
