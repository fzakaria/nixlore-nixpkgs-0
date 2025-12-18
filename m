From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 18:40:35 +0000
Message-ID: <471901.rc2632223248@nixpkgs.nixlore.dev>
In-Reply-To: <471901.patch.db467c36ec3a@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.patch.db467c36ec3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632223248
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -843,8 +843,9 @@ with pkgs;
>      inherit (darwin) signingUtils;
>    };
>  
> -  # No callPackage.  In particular, we don't want `img` *package* in parameters.
> -  vmTools = makeOverridable (import ../build-support/vm) { inherit pkgs lib; };
> +  vmTools = callPackage ../build-support/vm {
> +    img = pkgs.stdenv.hostPlatform.linux-kernel.target;

```suggestion
    img = stdenv.hostPlatform.linux-kernel.target;
```
