From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Fri, 23 Jan 2026 08:45:14 +0000
Message-ID: <481927.rc2720256566@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2720256566
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,484 @@
> [...]
> +    # HOST_NAME is a comma seperated string of allowedHosts
> +    HOST_NAME = concatStringsSep "," cfg.allowedHosts;
> +    HOST_PORT = toString cfg.port;
> +    DATABASE_TYPE = if usePostgres then "POSTGRES" else "";
> +    DATA_DIR = "${stateDir}";
> +  }
> +  // optionalAttrs usePostgres {
> +    POSTGRES_PORT = builtins.toString cfg.database.port;

There is some inconsistent use of `toString` and `builtins.toString` throughout the module. We should preferably only stick out with one style. 

```suggestion
    POSTGRES_PORT = toString cfg.database.port;
```
