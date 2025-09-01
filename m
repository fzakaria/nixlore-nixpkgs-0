From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Mon, 01 Sep 2025 16:51:04 +0000
Message-ID: <435249.rc2314348187@nixpkgs.nixlore.dev>
In-Reply-To: <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2314348187
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -47,43 +44,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      rm "$sourceRoot/subprojects/$subproject.wrap"
> +    done
>    '';
>  
> -  # tests try to access "~"
> -  postConfigure = ''
> -    export HOME=$(mktemp -d)
> +  patches = lib.optionals stdenv.targetPlatform.isDarwin [ ./darwin-clang.patch ];

It is generally a good idea to unconditionally apply patches so that if the patches are outdated, they fail to apply regardless of the developer's machine. 
```suggestion
  patches = [ ./darwin-clang.patch ];
```
