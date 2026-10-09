From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Fri, 09 Oct 2026 19:28:32 +0000
Message-ID: <549682.rc4233814318@nixpkgs.nixlore.dev>
In-Reply-To: <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4233814318
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
> @@ -0,0 +1,351 @@
> [...]
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" ];
> +      };
> +    };
> +
> +    services.mysql = {
> +      enable = true;
> +      package = pkgs.mariadb;

```suggestion
```

This definitely shouldn't decide the package version for users. The mysql module default should be relied on.
