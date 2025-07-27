From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixseparatedebuginfod2: init package and module
Date: Sun, 27 Jul 2025 18:14:05 +0000
Message-ID: <428845.rc2234084168@nixpkgs.nixlore.dev>
In-Reply-To: <428845.patch.22bb61d1f848@nixpkgs.nixlore.dev>
References: <428845@nixpkgs.nixlore.dev> <428845.patch.22bb61d1f848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428845#discussion_r2234084168
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nixseparatedebuginfod2.nix b/nixos/modules/services/development/nixseparatedebuginfod2.nix
> @@ -0,0 +1,96 @@
> [...]
> +        RestrictRealtime = true; # Prevent switching to RT scheduling
> +        MemoryDenyWriteExecute = true; # Maybe disable this for interpreters like python
> +        RestrictNamespaces = true;
> +
> +      };
> +    };
> +
> +    environment.debuginfodServers = [ "http://${url}" ];

```suggestion
    environment.debuginfodServers = lib.mkDefault [ "http://${url}" ];
```
