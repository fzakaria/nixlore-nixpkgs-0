From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Thu, 09 Apr 2026 17:41:06 +0000
Message-ID: <474696.rc3059643192@nixpkgs.nixlore.dev>
In-Reply-To: <474696.r4084291906@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.r4084291906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3059643192
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    postPatch
> +    cmakeBuildType
> +    dontStrip
> +    runtimeDependencies
> +    ;
> +
> +  src = fetchFromGitHub {
> +    inherit (shadps4.src) owner leaveDotGit postFetch;

Why do you inherit these? This is entirely different repository.

Also, `postFetch` could be replace by the newer `postCheckout`.
