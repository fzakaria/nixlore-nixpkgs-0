From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devenv: 1.11.2 -> 2.0
Date: Wed, 04 Mar 2026 00:03:14 +0000
Message-ID: <496385.rc2881103933@nixpkgs.nixlore.dev>
In-Reply-To: <496385.patch.f109adf791ee@nixpkgs.nixlore.dev>
References: <496385@nixpkgs.nixlore.dev> <496385.patch.f109adf791ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496385#discussion_r2881103933
X-GitHub-Login: xokdvium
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

Any chance this could live in the overrideScope? Seems suboptimal to cause rebuilds of nix >= 2.32 only for devenv, though I know it might be annoying to do.
