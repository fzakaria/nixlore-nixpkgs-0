From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devenv: 1.11.2 -> 2.0
Date: Wed, 04 Mar 2026 00:18:41 +0000
Message-ID: <496385.rc2881143695@nixpkgs.nixlore.dev>
In-Reply-To: <496385.rc2881103933@nixpkgs.nixlore.dev>
References: <496385@nixpkgs.nixlore.dev> <496385.rc2881103933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496385#discussion_r2881143695
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
> @@ -368,6 +368,8 @@ in
>    nix-main-c = callPackage ../src/libmain-c/package.nix { };
>  
>    nix-cmd = callPackage ../src/libcmd/package.nix { };
> +  # used by devenv, needs upstreaming
> +  ${whenAtLeast "2.32pre" "nix-cmd-c"} = callPackage ../src/libcmd-c/package.nix { };

I've tried to make it work but it seems like `workDir` needs this to be here. Ideas?
