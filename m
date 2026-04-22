From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prover9: 2009-11A -> 2026-3K
Date: Wed, 22 Apr 2026 12:57:55 +0000
Message-ID: <502667.rc3124092185@nixpkgs.nixlore.dev>
In-Reply-To: <502667.r4154816281@nixpkgs.nixlore.dev>
References: <502667@nixpkgs.nixlore.dev> <502667.r4154816281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502667#discussion_r3124092185
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prover9/package.nix b/pkgs/by-name/pr/prover9/package.nix
> @@ -1,74 +1,77 @@
> [...]
>  
> -  hardeningDisable = [ "format" ];
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    cctools.libtool
> +  ];
> +
> +  makeFlags = [
> +    "CC=${stdenv.cc}/bin/cc"

```suggestion
    "CC=${lib.getExe stdenv.cc}"
```
