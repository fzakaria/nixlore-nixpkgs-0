From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: cleanup, fix cuda build
Date: Mon, 07 Sep 2026 21:09:47 +0000
Message-ID: <561033.rc3952612530@nixpkgs.nixlore.dev>
In-Reply-To: <561033.patch.c7c8399010c3@nixpkgs.nixlore.dev>
References: <561033@nixpkgs.nixlore.dev> <561033.patch.c7c8399010c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561033#discussion_r3952612530
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
> @@ -1,47 +1,96 @@
> [...]
> -    url = "http://ceres-solver.org/ceres-solver-${finalAttrs.version}.tar.gz";
> -    sha256 = "sha256-SLIwKnmG7OFyiYR3w7zW3rj7XPGbMye8SZaarUzt6C0=";
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ceres-solver";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "ceres-solver";
```
nit: https://github.com/NixOS/nixpkgs/issues/277994
