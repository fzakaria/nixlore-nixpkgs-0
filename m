From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Fri, 04 Sep 2026 20:35:26 +0000
Message-ID: <553976.rc3937719334@nixpkgs.nixlore.dev>
In-Reply-To: <553976.rc3908524216@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev> <553976.rc3908524216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#discussion_r3937719334
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -112,7 +112,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      lib.optionals useSharedLibraries [
>        bzip2
> -      curlMinimal
> +      (curlMinimal.override {
> +        # TODO: remove this override on staging
> +        gssSupport = true;
> +        scpSupport = !stdenv.hostPlatform.isSunOS;
> +      })

I tend to find the most difficult part of getting a PR merged is getting someone to actually press the merge button once everyone's happy, so only needing that to happen once is better than twice, but again I don't have particularly strong feelings here.
