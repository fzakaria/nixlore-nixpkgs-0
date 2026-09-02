From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 06:56:19 +0000
Message-ID: <558890.rc3911527107@nixpkgs.nixlore.dev>
In-Reply-To: <558890.r5086497605@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.r5086497605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3911527107
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
> @@ -1,40 +1,81 @@
> [...]
> -        "--version-regex=^v([\\d.]+)$"
> -      ];
> -    };
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (nix-update-script {
> +        extraArgs = [
> +          "--use-github-releases"
> +          "--version-regex=^typescript/v([\\d.]+)$"

This should also be updated same as the `src`.
