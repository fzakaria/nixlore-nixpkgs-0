From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: fix cygwin build
Date: Sun, 25 Jan 2026 02:54:09 +0000
Message-ID: <483426.rc2724799700@nixpkgs.nixlore.dev>
In-Reply-To: <483426.rc2724785877@nixpkgs.nixlore.dev>
References: <483426@nixpkgs.nixlore.dev> <483426.rc2724785877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483426#discussion_r2724799700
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

We'd have to duplicate the version check, or do something clever like add a new `awsPackage ? ...` input and reference that.  I don't really like either of those options, but maybe you have a preference or a better suggestion.

We'd also have to remove cygwin from the platforms rather than just marking it broken.
