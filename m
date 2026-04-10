From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableaunoir: init at 0.1-unstable-2026-03-11
Date: Fri, 10 Apr 2026 13:10:02 +0000
Message-ID: <494879.rc3064452119@nixpkgs.nixlore.dev>
In-Reply-To: <494879.patch.fdf0a238c03c@nixpkgs.nixlore.dev>
References: <494879@nixpkgs.nixlore.dev> <494879.patch.fdf0a238c03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494879#discussion_r3064452119
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tableaunoir.nix b/nixos/modules/services/web-apps/tableaunoir.nix
> @@ -0,0 +1,104 @@
> [...]
> +        RuntimeDirectory = "tableaunoir";
> +      };
> +      script = ''
> +        ${package}/ws-server/tableaunoir-ws
> +      '';
> +    };
> +
> +    services.nginx.virtualHosts =

this looks like it can be simplified to use `lib.mkMerge` and `lib.mkIf`, see [docs](https://nixos.org/manual/nixos/stable/#sec-option-definitions-merging)
