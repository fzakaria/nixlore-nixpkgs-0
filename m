From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Thu, 27 Aug 2026 13:59:42 +0000
Message-ID: <552946.rc3872426506@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r3872426506
X-GitHub-Login: SuperSandro2000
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

Why not use EnvironmentFile instead?
