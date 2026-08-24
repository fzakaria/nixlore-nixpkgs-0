From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gershwin-system: init at 0-unstable-2026-08-19
Date: Mon, 24 Aug 2026 22:17:37 +0000
Message-ID: <556229.rc3847925498@nixpkgs.nixlore.dev>
In-Reply-To: <556229.patch.4ade5a1a289c@nixpkgs.nixlore.dev>
References: <556229@nixpkgs.nixlore.dev> <556229.patch.4ade5a1a289c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556229#discussion_r3847925498
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gershwin-system/package.nix b/pkgs/by-name/ge/gershwin-system/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuildPhase
> +    export DESTDIR=$out
> +    make
> +    runHook postBuildPhase
> +  '';

our default phase is building with `make`, so you can just:
```suggestion
  env.DESTDIR = placeholder "out";
```
