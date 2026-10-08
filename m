From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Thu, 08 Oct 2026 11:25:45 +0000
Message-ID: <571418.rc4218305075@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4218305075
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    libxi
> +    wayland
> +    vulkan-loader
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    install -Dm444 $sourceRoot/packaging/linux/ai.storyteller.photocraft.desktop \
> +      $out/share/applications/ai.storyteller.photocraft.desktop

Hi, thanks for the work. [Running `nixpkgs-review` on this PR](https://github.com/airone01/nixpkgs-review-gha/actions/runs/37766611088/job/113275783842), I get the following error.

```
  photocraft> Finished cargoCheckHook
  photocraft> checkPhase completed in 9 minutes 12 seconds
  photocraft> Running phase: installPhase
  photocraft> Executing cargoInstallHook
  photocraft> install: cannot stat 'source/packaging/linux/ai.storyteller.photocraft.desktop': No such file or directory
```
