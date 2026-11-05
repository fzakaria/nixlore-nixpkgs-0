From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Thu, 05 Nov 2026 13:49:00 +0000
Message-ID: <552946.rc4481223445@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4481223445
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,335 @@
> [...]
> +  };
> +
> +  startScript = pkgs.writeShellScript "jellystat-start" ''
> +    set -euo pipefail
> +
> +    ${lib.concatStringsSep "\n" (
> +      lib.mapAttrsToList (name: file: ''
> +        export ${name}="$(${pkgs.coreutils}/bin/cat ${lib.escapeShellArg file})"

Use this to avoid needing cat. Further, I think the `file` here should be `"$CREDENTIALS_DIRECTORY"/${name}` where `name` is a key from `systemd.services.jellystat.serviceConfig.LoadCredentials`. One possible example to follow is that of [homebox](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/homebox.nix).
```suggestion
        export ${name}="$(< ${lib.escapeShellArg file})"
```
