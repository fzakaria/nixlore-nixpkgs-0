From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Mon, 20 Apr 2026 15:05:59 +0000
Message-ID: <508844.rc3111646846@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3111646846
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,409 @@
> [...]
> +        type = lib.types.nullOr lib.types.str;
> +        example = "localhost";
> +        description = "Database host or socket path.";
> +      };
> +      dbport = lib.mkOption {
> +        type = lib.types.nullOr lib.types.port;
> +        example = 5432;
> +        description = "Database host port.";

```suggestion
      dbhost = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        example = "localhost";
        description = "Database host or socket path.";
      };
      dbport = lib.mkOption {
        type = lib.types.nullOr lib.types.port;
        default = null;
        example = 5432;
        description = "Database host port.";
```

Seems like these need to be explicitly defaulted to `null`.
