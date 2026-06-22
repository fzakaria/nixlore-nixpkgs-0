From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Mon, 22 Jun 2026 02:23:29 +0000
Message-ID: <523484.rc3449493882@nixpkgs.nixlore.dev>
In-Reply-To: <523484.rc3449381356@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.rc3449381356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3449493882
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -3,14 +3,18 @@
> [...]
> +  cmake,
>    fetchFromGitHub,
>    buildGoModule,
>    bash,
>    chromedriver,
>    nodejs_24,
> -  python3,
> +  python314,

Upstream now pins the main authentik project to Python 3.14: the root `pyproject.toml` and `uv.lock` both have `requires-python = "==3.14.*"`. Some bundled Python subpackages still allow 3.13, but the application itself is no longer declared compatible with it, so this switches the nixpkgs package to `python314` to match upstream.
