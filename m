From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Fri, 22 May 2026 21:14:14 +0000
Message-ID: <520696.rc3291241032@nixpkgs.nixlore.dev>
In-Reply-To: <520696.rc3290197638@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev> <520696.rc3290197638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696#discussion_r3291241032
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smpmgr/package.nix b/pkgs/by-name/sm/smpmgr/package.nix
> @@ -27,11 +27,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  dependencies =
> +    with python3Packages;
> +    [
> +      readchar
> +      smpclient
> +      typer
> +    ]
> +    ++ lib.concatAttrValues smpclient.optional-dependencies;

Applied in 5471a6a — `smpmgr` now uses `++ smpclient.optional-dependencies.all`. Thanks!
