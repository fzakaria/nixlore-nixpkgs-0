From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Fri, 07 Nov 2025 12:19:58 +0000
Message-ID: <455502.rc2503226077@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2501505325@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2501505325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2503226077
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    owner = "nodejs";
> +    repo = "corepack";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-dZ5gVcrBNeyyZ10rU0HQaHUisL3sBZanTusPjMME8lk=";
> +  };
> +
> +  patches = [
> +    ./sqlite.patch

> Why is that dependency not needed? Or are you simply removing it because it otherwise fails to build?

A little bit of both. As explained in https://github.com/NixOS/nixpkgs/blob/725aee4d98e266ccc860d91180d183d0a89baaa3/pkgs/by-name/co/corepack/sqlite.patch#L1-L2 it's only useful to run tests on Node.js 20.x, which we don't really care IMO; and since the build is failing on OfBorg with it, it's easier to simply remove it.
