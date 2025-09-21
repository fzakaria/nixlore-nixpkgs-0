From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sun, 21 Sep 2025 18:44:05 +0000
Message-ID: <444420.rc2366344866@nixpkgs.nixlore.dev>
In-Reply-To: <444420.rc2366309669@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev> <444420.rc2366309669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#discussion_r2366344866
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -62,16 +62,12 @@ The above expression is called using these arguments by default:
> [...]
>  
> -```nix
> -{
> -  libfoo = callPackage ../by-name/so/some-package/package.nix { libbar = libbar_2; };
> -}
> -```
> +This approach also has the benefit that, if the expectation of the package changes to require a different version of `libbar`, a downstream user with an override of this argument will receive an error.
> +This is comparable to a merge conflict in git: It's much better to be forced to explicitly address the conflict instead of silently keeping the override - which might lead to a different problem that is likely much harder to debug.

It's the discussion in this PR that started with `jdk_maptool`, turned into `withJDK` in my comment in https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315005328 and ended up as `withJdkPackage` in https://github.com/NixOS/nixpkgs/pull/444420#pullrequestreview-3249132874.
