From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Mon, 18 May 2026 17:51:41 +0000
Message-ID: <519802.rc3260921774@nixpkgs.nixlore.dev>
In-Reply-To: <519802.rc3260329196@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.rc3260329196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3260921774
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -181,8 +195,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  );
> +
>    postInstall = ''
> -    wrapProgram "$out/bin/M2" \
> +    substituteInPlace "$out/bin/M2" \
> +      --replace-fail "/bin/sh" "${runtimeShell}"
> +
> +    wrapProgram "$out/bin/M2-binary" \

I think that `Foreign Functions` is okay.  I have a `nixpkgs-review-gha` test action running right now and the `aarch64-darwin` build has already passed (`x86_64-darwin` has been building `singular` for 4 hours now).  I'm also working on a separate commit to ditch the `M2` wrapper that builds automatically in favor of a `makeWrapper` output.  I don't like that in the current build, `M2-binary` is available in `bin`, when it won't work properly on its own.  It requires a little involved editing of the build process, so I will commit it once this is finished with so I can use your fixes without doing a ton of manual rebasing.
