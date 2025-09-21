From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sun, 21 Sep 2025 18:08:46 +0000
Message-ID: <444420.rc2366332535@nixpkgs.nixlore.dev>
In-Reply-To: <444420.rc2366309669@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev> <444420.rc2366309669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#discussion_r2366332535
X-GitHub-Login: SomeoneSerge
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

> This just sounds like logseq was not well maintained.

I believe that's mistaking forest for the trees. There's plenty of packages that despite all maintenance effort never manage to keep up with the pace of their transitive dependencies. They can still be useful for many reasons, but the first reason is that the derivation is not the end-product, the lambda is.

> But.. how is that related to this PR?

My concern is that contributors may take "it is preferable to use `libbar_2` as a argument name instead" to extrapolate far beyond undeniably reasonable instances like `eigen3` or `numpy2`, and to the more questionable ones like `boost`, `protobuf`, `cudaPackages`, `electron`, etc., which tend to have a lot of non-deprecated releases simultaneously, and fairly blurry boundaries. This would make customization immediately harder, possibly prompt changes that would not persist and would not help with the future work for when we finally get around to cleanup the callPackage/makeScope* situation
