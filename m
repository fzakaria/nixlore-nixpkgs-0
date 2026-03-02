From: "rfay" <rfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Mon, 02 Mar 2026 03:15:42 +0000
Message-ID: <494539.rc2870318373@nixpkgs.nixlore.dev>
In-Reply-To: <494539.patch.e81731a8b52d@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev> <494539.patch.e81731a8b52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#discussion_r2870318373
X-GitHub-Login: rfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
> @@ -35,6 +50,11 @@ buildGoModule (finalAttrs: {
>    doCheck = false;
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # make buildx available, it uses docker as a library

```suggestion
    # make buildx available, it is a docker plugin which docker-compose uses and thus DDEV requires
```
