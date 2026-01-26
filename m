From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Mon, 26 Jan 2026 15:54:19 +0000
Message-ID: <458083.rc2728178708@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2728178708
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,280 @@
> [...]
> +
> +    # Install SWT jar into our mutable repository
> +    mvn install:install-file \
> +      -Dfile=$(pwd)/swt-4.36.jar \
> +      -DgroupId=org.eclipse.swt \
> +      -DartifactId=${finalAttrs.finalPackage.passthru.swtArtifactId} \
> +      -Dpackaging=jar \
> +      -Dversion=4.36 \

So what has changed exactly since the last time we tried to tackle this? Now we simply don't update `swt` or try to use a latter `swt` such as version 4.38?
