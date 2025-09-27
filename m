From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.compat: fix LLVM builds
Date: Sat, 27 Sep 2025 11:23:51 +0000
Message-ID: <445833.rc2384088584@nixpkgs.nixlore.dev>
In-Reply-To: <445833.rc2376406439@nixpkgs.nixlore.dev>
References: <445833@nixpkgs.nixlore.dev> <445833.rc2376406439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445833#discussion_r2384088584
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
> @@ -9,7 +9,7 @@
>    pam ? null,
>    isStatic ? stdenv.hostPlatform.isStatic,
>    go,
> -  withGo ? lib.meta.availableOn stdenv.buildPlatform go && stdenv.hostPlatform.go.GOARCH != null,
> +  withGo ? lib.meta.availableOn stdenv.buildPlatform go && stdenv.hostPlatform.go.GOARCH != null && !stdenv.hostPlatform.useLLVM,

Is go supposed to work with LLVM?  I'm wondering whether other LLVM-using distros would have encountered this.
