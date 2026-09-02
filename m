From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Wed, 02 Sep 2026 01:31:26 +0000
Message-ID: <544604.rc3909938973@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.1f27f624970b@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.1f27f624970b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r3909938973
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hindsight-api.nix b/nixos/modules/services/misc/hindsight-api.nix
> @@ -0,0 +1,230 @@
> [...]
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe' cfg.package "hindsight-api"}";
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +        Type = "simple";
> +        Restart = "on-failure";
> +        RestartSec = 5;
> +        User = "hindsight";
> +        Group = "hindsight";

Can we use DynamicUser, drop the explicit user/group here and below? I'm not seeing a lot of value for this service to specify these.
