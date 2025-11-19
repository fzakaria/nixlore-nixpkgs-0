From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Wed, 19 Nov 2025 11:00:00 +0000
Message-ID: <462254.rc2541517669@nixpkgs.nixlore.dev>
In-Reply-To: <462254.patch.b89ec13fda8b@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev> <462254.patch.b89ec13fda8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#discussion_r2541517669
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,257 @@
> [...]
> +        mkdir -p .m2/repository
> +
> +        # Copy SWT jar to a fixed location to avoid path dependencies
> +        cp ${swt}/jars/swt.jar swt-4.36.jar
> +
> +        # Install SWT jar from fixed location
> +        mvn install:install-file \
> +          -Dfile=$(pwd)/swt-4.36.jar \

BTW @mio-19 I noticed here you have a very specific version of swt written. Are you sure it won't be a bit more correct to use `${swt.version}`?
