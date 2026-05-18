From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Mon, 18 May 2026 12:46:22 +0000
Message-ID: <519802.rc3258989876@nixpkgs.nixlore.dev>
In-Reply-To: <519802.rc3258922410@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.rc3258922410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3258989876
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -181,6 +195,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  env.LDFLAGS = lib.concatStringsSep " " (
> +    lib.optionals stdenv.hostPlatform.isDarwin [
> +      "-lblas"
> +    ]
> +  );
> +
>    postInstall = ''

No, it only changes the shebang of `.M2-wrapped`.
