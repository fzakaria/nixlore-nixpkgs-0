From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Tue, 15 Sep 2026 18:00:09 +0000
Message-ID: <544604.rc4018671273@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.f2fb02908233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r4018671273
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hindsight-api-slim/default.nix b/pkgs/development/python-modules/hindsight-api-slim/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +      runCommand "${finalAttrs.pname}-cli-help-test"
> +        {
> +          nativeBuildInputs = [ finalAttrs.finalPackage ];
> +        }
> +        ''
> +          hindsight-api --help
> +          touch $out
> +        '';

Can we replace this with versionCheckHook in the main derivation?
