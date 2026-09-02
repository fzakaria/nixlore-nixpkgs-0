From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giflib: fix cross compilation from Darwin
Date: Wed, 02 Sep 2026 21:10:17 +0000
Message-ID: <556267.rc3918690576@nixpkgs.nixlore.dev>
In-Reply-To: <556267.patch.2bec3e64a86e@nixpkgs.nixlore.dev>
References: <556267@nixpkgs.nixlore.dev> <556267.patch.2bec3e64a86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556267#discussion_r3918690576
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/giflib/package.nix b/pkgs/by-name/gi/giflib/package.nix
> @@ -48,7 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    makeFlags = [
>      "PREFIX=${placeholder "out"}"
> -  ];
> +  ]
> +  ++ lib.optional (
> +    stdenv.buildPlatform.parsed.kernel.name != stdenv.hostPlatform.parsed.kernel.name
> +  ) "UNAME=${if stdenv.hostPlatform.isDarwin then "Darwin" else "Linux"}";

```suggestion
  ) "UNAME=${stdenv.hostPlatform.uname.system}";
```
