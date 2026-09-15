From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Tue, 15 Sep 2026 17:57:21 +0000
Message-ID: <544604.rc4018642706@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.1f27f624970b@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.1f27f624970b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r4018642706
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hindsight-api.nix b/nixos/modules/services/misc/hindsight-api.nix
> @@ -0,0 +1,226 @@
> [...]
> +        // {
> +          HINDSIGHT_API_HOST = cfg.host;
> +          HINDSIGHT_API_PORT = toString cfg.port;
> +        }
> +        // (lib.optionalAttrs (dbUri != null) { HINDSIGHT_API_DATABASE_URL = dbUri; });
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe' cfg.package "hindsight-api"}";

```suggestion
        ExecStart = lib.getExe cfg.package;
```

The mainProgram is already hindsight-api
