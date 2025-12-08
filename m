From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnet: modernize & make bashless
Date: Mon, 08 Dec 2025 18:21:22 +0000
Message-ID: <467210.rc2599656632@nixpkgs.nixlore.dev>
In-Reply-To: <467210.rc2597080821@nixpkgs.nixlore.dev>
References: <467210@nixpkgs.nixlore.dev> <467210.rc2597080821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467210#discussion_r2599656632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnet/package.nix b/pkgs/by-name/li/libnet/package.nix
> @@ -18,12 +19,24 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  strictDeps = true;
> +  enableParallelBuilding = true;
> +
> +  outputs = [
> +    "out"
> +    "lib"

That fails with
```
error: build of '/nix/store/g90n1r8lsyl9nmpx8a2agv29phhzc4jy-libnet-1.3.drv' on 'ssh-ng://clara.dse.in.tum.de' failed: cycle detected in build of '/nix/store/g90n1r8lsyl9nmpx8a2agv29phhzc4jy-libnet-1.3.drv' in the references of output 'dev' from output 'out'
```

which I gave as feedback already here https://github.com/NixOS/nixpkgs/pull/467210#issuecomment-3612912672
