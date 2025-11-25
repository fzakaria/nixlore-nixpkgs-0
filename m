From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: add a few missing build-time options
Date: Tue, 25 Nov 2025 04:03:33 +0000
Message-ID: <446397.rc2558476272@nixpkgs.nixlore.dev>
In-Reply-To: <446397.rc2556367524@nixpkgs.nixlore.dev>
References: <446397@nixpkgs.nixlore.dev> <446397.rc2556367524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446397#discussion_r2558476272
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
> @@ -3,7 +3,10 @@
>    stdenv,
>    fetchFromGitHub,
>    cmake,
> -  enableAvx2 ? false,
> +  openssl,
> +  enableSIMD ? false,

```suggestion
  enableSIMD ? stdenv.hostPlatform.avx2Support,
```
