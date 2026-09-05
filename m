From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 05 Sep 2026 07:57:26 +0000
Message-ID: <552946.rc3939933117@nixpkgs.nixlore.dev>
In-Reply-To: <552946.rc3872426506@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.rc3872426506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r3939933117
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

because this connects together raw secrets, theyre not in the like `SECRET=<tyhing>`, so I can't just dump it straight into environment file. Other modules in nixpkgs do this same pattern (`ncps.nix`, `mastodon.nix`). So its basically just transforming the unformatted file inputs into proper secrets that jellystat can use. AFAICT `mastodon.nix` does end up transforming it into an environment file with an extra service, but I kinda figured for a program like this, the extra service wasn't needed when I can get the secrets reliably transformed like this. EnvironmentFile would just complicate it further
