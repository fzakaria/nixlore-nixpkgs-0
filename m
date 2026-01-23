From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Fri, 23 Jan 2026 08:41:25 +0000
Message-ID: <481927.rc2720239703@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2720239703
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,484 @@
> [...]
> +
> +  envVars = {
> +    # HOST_IP is used in the package derivation
> +    HOST_IP = cfg.hostName;
> +    # HOST_NAME is a comma seperated string of allowedHosts
> +    HOST_NAME = concatStringsSep "," cfg.allowedHosts;
> +    HOST_PORT = toString cfg.port;
> +    DATABASE_TYPE = if usePostgres then "POSTGRES" else "";

```suggestion
    DATABASE_TYPE = lib.optionalString usePostgres "POSTGRES";
```

We could also set it to empty string here, and then in `optionalAttrs usePostgres` set it to the proper value since the latter will override the former.
