From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrtg: gcc14 broke detection of print format specifiers
Date: Sat, 18 Oct 2025 10:58:14 +0000
Message-ID: <453032.rc2442154607@nixpkgs.nixlore.dev>
In-Reply-To: <453032.patch.d1911335cc74@nixpkgs.nixlore.dev>
References: <453032@nixpkgs.nixlore.dev> <453032.patch.d1911335cc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453032#discussion_r2442154607
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrtg/package.nix b/pkgs/by-name/mr/mrtg/package.nix
> @@ -32,6 +32,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    # gcc14 broke detection of printf format specifiers
> +    # building from master seems to be fixed upstream, so next release can (likely) drop the patch
> +    # just keep the CFLAGS below
> +    ./configure-long-long-format-gcc14.patch
> +  ];
> +  CFLAGS = "-Werror=format";

 ```suggestion
  env.NIX_CFLAGS_COMPILE = "-Werror=format";
```
