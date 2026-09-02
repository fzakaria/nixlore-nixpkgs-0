From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Wed, 02 Sep 2026 20:38:49 +0000
Message-ID: <553326.rc3918438829@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3918438829
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
> @@ -44,7 +44,12 @@ in
> [...]
>    jdk = jetbrains.jdk-no-jcef;
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +  buildInputs = [
> +    python3
> +    python3.pkgs.setuptools
> +    jetbrains.cythonDebugSpeedupsHook
> +  ]

Same: some of these should be `nativeBuildInputs` as they're only needed during the build, not once installed.
