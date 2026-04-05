From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Sun, 05 Apr 2026 03:14:59 +0000
Message-ID: <506426.rc3036338098@nixpkgs.nixlore.dev>
In-Reply-To: <506426.rc3035984661@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev> <506426.rc3035984661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#discussion_r3036338098
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalar-fastapi/default.nix b/pkgs/development/python-modules/scalar-fastapi/default.nix
> @@ -23,27 +18,24 @@
> [...]
> +  version = "1.8.1";
>    pyproject = true;
>  
> -  src = fetchPypi {
> -    pname = "scalar_fastapi";
> -    inherit version;
> -    hash = "sha256-XTzJbw84TTiLWKuldqkDuQfjyY2sqxM5ByIQ6UbE8DM=";
> +  src = fetchFromGitHub {

They almost do, but not every monorepo tag/release includes a arelease of the scalar-fastapi package. We could use the tag `release-2026-03-18-64b7ff5` in place of this direct commit reference.

The downside of course is that detecting updates becomes harder if we cannot simply rely on GitHub releases, using PyPI for that is easier.

I'll just drop the last commit (ba6620cf1df0361c9737822330edba8bd5816377) then we're back on PyPI, but we won't have tests.
