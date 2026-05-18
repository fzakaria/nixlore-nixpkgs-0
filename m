From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Mon, 18 May 2026 19:02:38 +0000
Message-ID: <519802.rc3261351619@nixpkgs.nixlore.dev>
In-Reply-To: <519802.rc3260329196@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.rc3260329196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3261351619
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

Agreed, wrapping the wrapper itself was never the best way to do this.
