From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Wed, 08 Oct 2025 04:02:43 +0000
Message-ID: <427863.rc2412442847@nixpkgs.nixlore.dev>
In-Reply-To: <427863.patch.333ee82a8417@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.patch.333ee82a8417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2412442847
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isocline/package.nix b/pkgs/by-name/is/isocline/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp $src/include/*.h $out/include
> +
> +    ${lib.optionalString (!stdenv.hostPlatform.isMinGW) ''
> +      mv -t $out/bin example
> +    ''}
> +    ${lib.optionalString stdenv.hostPlatform.isMinGW ''
> +      mv -t $out/bin example.exe
> +    ''}

Let's replace this with:

```
let
  suffix = lib.optionalString stdenv.hostPlatform.isMinGW ".exe"
in
```

Also, is it necessary to install this example?
