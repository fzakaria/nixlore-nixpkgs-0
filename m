From: "lapo-luchini" <lapo-luchini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcommander: init at 6.1.0
Date: Tue, 01 Dec 2026 08:33:20 +0000
Message-ID: <574321.rc4751252985@nixpkgs.nixlore.dev>
In-Reply-To: <574321.rc4688857020@nixpkgs.nixlore.dev>
References: <574321@nixpkgs.nixlore.dev> <574321.rc4688857020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574321#discussion_r4751252985
X-GitHub-Login: lapo-luchini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcommander/package.nix b/pkgs/by-name/mc/mcommander/package.nix
> @@ -75,9 +80,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  passthru.updateScript = writeScript "update-mcommander" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl pcre2 common-updater-scripts
> +
> +    set -eu -o pipefail
> +
> +    # Expect the JSON of the latest GitHub release ("tag_name": "v6.1.0").
> +    new_version="$(curl -s https://api.github.com/repos/blue-panels/mcommander/releases/latest | pcre2grep -o1 '"tag_name": *"v((([0-9]+)(\.[0-9]+)*))')"

Now that the source is `fetchFromGitHub`, it should use the token automatically.
