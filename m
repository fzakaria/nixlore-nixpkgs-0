From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: add curl to LD_LIBRARY_PATH
Date: Sun, 21 Dec 2025 20:54:15 +0000
Message-ID: <464807.rc2638102095@nixpkgs.nixlore.dev>
In-Reply-To: <464807.patch.3e3934073fce@nixpkgs.nixlore.dev>
References: <464807@nixpkgs.nixlore.dev> <464807.patch.3e3934073fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464807#discussion_r2638102095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -27,7 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
>      copyDesktopItems
>      makeWrapper
>    ];
> -  buildInputs = [ love ] ++ lib.optional withMods lovely-injector;
> +  buildInputs = [
> +    love
> +  ]
> +  ++ lib.optional withMods [

```suggestion
  ++ lib.optionals withMods [
```
