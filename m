From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jinja2-cli: add jonasfranke to maintainers
Date: Wed, 09 Dec 2026 23:26:44 +0000
Message-ID: <599798.rc4865226109@nixpkgs.nixlore.dev>
In-Reply-To: <599798.rc4864646672@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev> <599798.rc4864646672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798#discussion_r4865226109
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209232644.Ccs8Wqx7TICf7mrrITVRdeuABaTHUIQFZtI-3Lcwr5I@z>

> diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
> @@ -13,26 +14,31 @@
> [...]
> +  build-system = [
> +    python3.pkgs.uv-build
>    ];
> 
> +  # Upstream pins uv_build version
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"

This is pretty typical: upstream pins (which they often intend for their own use only) are often too tight for nixpkgs. Because it's in `build-system` and not `dependencies`, we're stuck patching (instead of using `pythonRelaxDeps`).

It does look like they've loosened it a bit on their main branch, but not enough for our uv-build version.
