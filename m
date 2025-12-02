From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add frontend build support to fix missing app/dist (fixes darwin)
Date: Tue, 02 Dec 2025 16:32:52 +0000
Message-ID: <463322.rc2581975035@nixpkgs.nixlore.dev>
In-Reply-To: <463322.patch.1ea9b6337cfc@nixpkgs.nixlore.dev>
References: <463322@nixpkgs.nixlore.dev> <463322.patch.1ea9b6337cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463322#discussion_r2581975035
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -211,6 +226,13 @@ goBuild (finalAttrs: {
> [...]
>      ''
> +      ${lib.optionalString withUi ''
> +        # Build the frontend UI (required before Go build due to embed directive)
> +        pushd app/ui/app
> +        npm run build
> +        popd
> +      ''}
> +

I believe this will fail to build if `withUi = false` on a platform that Ollama expects it on. So need to `rm -r app` if `!withUi`.
