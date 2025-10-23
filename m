From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 06:37:05 +0000
Message-ID: <454551.rc2454069834@nixpkgs.nixlore.dev>
In-Reply-To: <454551.rc2453959055@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.rc2453959055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2454069834
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iio-niri.nix b/nixos/modules/programs/iio-niri.nix
> @@ -0,0 +1,58 @@
> [...]
> +      description = "IIO-Niri";
> +      wantedBy = [ cfg.niriUnit ];
> +      bindsTo = [ cfg.niriUnit ];
> +      partOf = [ cfg.niriUnit ];
> +      after = [ cfg.niriUnit ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${getExe cfg.package} ${concatStringsSep " " cfg.extraArgs}";

Resolved in [7799032](https://github.com/NixOS/nixpkgs/pull/454551/commits/7799032ccac2ad78d9cbfe5e1f97cd3ed9531e57)
