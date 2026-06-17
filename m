From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 17 Jun 2026 18:16:43 +0000
Message-ID: <524195.rc3430505548@nixpkgs.nixlore.dev>
In-Reply-To: <524195.rc3430115128@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.rc3430115128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3430505548
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = docker-sbx;
> +    command = "sbx version";

The nixpkgs manual recommends using versionCheckHook instead of testers.testVersion unless the build takes a long time, so I do think using versionCheckHook makes more sense regardless.
The nixpkgs repo unfortunately has a lot of bad practices in it since its so big (for example, a lot of patchelfHook derivations use `stdenv.cc.lib` instead of `gccForLibs`, which is wrong for musl-based stdenvs).
