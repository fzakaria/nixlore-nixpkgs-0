From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: add pname and version, also move to by-name
Date: Sat, 24 Jan 2026 10:17:16 +0000
Message-ID: <482978.rc2724012616@nixpkgs.nixlore.dev>
In-Reply-To: <482978.patch.f9369208ac89@nixpkgs.nixlore.dev>
References: <482978@nixpkgs.nixlore.dev> <482978.patch.f9369208ac89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482978#discussion_r2724012616
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cabal2nix/package.nix b/pkgs/by-name/ca/cabal2nix/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  inherit (cabal2nix-unwrapped) pname version meta;
> +  nativeBuildInputs = [ buildPackages.makeWrapper ];
> +  paths = [ cabal2nix-unwrapped ];
> +  postBuild = ''
> +    wrapProgram $out/bin/cabal2nix \
> +      --prefix PATH ":" "${
> +        lib.makeBinPath [
> +          nix

You'll have to solve the conflict with https://github.com/NixOS/nixpkgs/commit/e0710dc8afd7e8e786a72aace9f5b874f099bb4d here.


```suggestion
```
