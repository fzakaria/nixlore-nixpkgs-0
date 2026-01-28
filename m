From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 28 Jan 2026 16:31:03 +0000
Message-ID: <458083.rc2737480666@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2728178708@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2728178708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2737480666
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

> this pr doesn't touch swt; we might try to update swt in a new pr

I can see that, I was mostly wondering if the fact we don't version bump `swt` is the only thing that has changed since the last tackle with these 2 packages. Assuming the answer is yes, I have an idea how can we be more clear about the fact that updating `swt` breaks `tuxguitar`: Let's use here `-Dversion=${swt.version}` and `-Dfile=$(pwd)/swt-${swt.version}.jar` etc. Then let's mark `tuxguitar` as broken if `lib.versionAtLeast swt.version "4.37"`, and put there a comment with the best info we have managed to glean. What do you think?
