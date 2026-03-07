From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.91.1 -> 4.115.0
Date: Sat, 07 Mar 2026 21:48:37 +0000
Message-ID: <486785.rc2900635889@nixpkgs.nixlore.dev>
In-Reply-To: <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
References: <486785@nixpkgs.nixlore.dev> <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486785#discussion_r2900635889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
> @@ -74,59 +74,48 @@ let
> [...]
> -    outputHashMode = "recursive";
> -    outputHashAlgo = "sha256";
> -    outputHash = "sha256-LCmygPid6VJqR1PCOMk/Hc6bo4nwsLwYr7O1p3FQVvQ=";
> -  };
> +  nodeModules =
> +    runCommand "code-server-node-modules"
> +      {
> +        inherit (finalAttrs) src nativeBuildInputs;

```suggestion
        inherit (finalAttrs) src;
        nativeBuildInputs = finalAttrs.nativeBuildInputs ++ [
          prefetch-npm-deps
        ];
```
