From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/temporal: init module
Date: Sun, 24 Aug 2025 13:54:00 +0000
Message-ID: <436466.rc2296670358@nixpkgs.nixlore.dev>
In-Reply-To: <436466.patch.397d5560f235@nixpkgs.nixlore.dev>
References: <436466@nixpkgs.nixlore.dev> <436466.patch.397d5560f235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436466#discussion_r2296670358
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/temporal/default.nix b/nixos/modules/services/cluster/temporal/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +      }
> +      // (lib.optionalAttrs (usingDefaultDataDir) {
> +        StateDirectory = "temporal";
> +        StateDirectoryMode = "0700";
> +      });
> +    };
> +
> +    environment.systemPackages = [ cfg.package ];

What is the use case for having it in the system PATH?
