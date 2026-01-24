From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: fix cygwin build
Date: Sat, 24 Jan 2026 19:07:04 +0000
Message-ID: <483426.rc2724506854@nixpkgs.nixlore.dev>
In-Reply-To: <483426.rc2724498964@nixpkgs.nixlore.dev>
References: <483426@nixpkgs.nixlore.dev> <483426.rc2724498964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483426#discussion_r2724506854
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libstore/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore/package.nix
> @@ -25,7 +25,8 @@
>  
>    withAWS ?
>      # Default is this way because there have been issues building this dependency
> -    lib.meta.availableOn stdenv.hostPlatform aws-c-common,
> +    # TODO: aws-crt-cpp is broken on cygwin, find a good way to check that here
> +    lib.meta.availableOn stdenv.hostPlatform aws-c-common && !stdenv.hostPlatform.isCygwin,

I started doing something like that in https://github.com/NixOS/nixpkgs/pull/468273, but the consensus seemed to be that it was a bad idea to control features by broken state.
