From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 07 Nov 2026 08:20:23 +0000
Message-ID: <552946.rc4500866717@nixpkgs.nixlore.dev>
In-Reply-To: <552946.rc3872426506@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.rc3872426506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4500866717
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,321 @@
> [...]
> +  startScript = pkgs.writeShellScript "jellystat-start" ''
> +    set -euo pipefail
> +
> +    ${lib.concatStringsSep "\n" (
> +      lib.mapAttrsToList (name: file: ''
> +        export ${name}="$(${pkgs.coreutils}/bin/cat ${lib.escapeShellArg file})"
> +      '') secretFiles
> +    )}

The latest change should address this @SuperSandro2000, using LoadCredentials in the service to keep things outta the nix store.

also dropped the use of cat as suggested by tebriel
