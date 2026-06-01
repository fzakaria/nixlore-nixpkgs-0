From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn-frontend: 1.16.0 -> 1.24.0
Date: Mon, 01 Jun 2026 09:54:19 +0000
Message-ID: <526689.rc3333212109@nixpkgs.nixlore.dev>
In-Reply-To: <526689.patch.916a74306701@nixpkgs.nixlore.dev>
References: <526689@nixpkgs.nixlore.dev> <526689.patch.916a74306701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526689#discussion_r3333212109
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
> @@ -13,19 +11,19 @@
>    gitUpdater,
>    lib,
>    libcublas,
> -  ninja,
>    nlohmann_json,
> +
> +  withSamples ? true,
> +  withTests ? false,

I'm inclined to make these default to false because they aren't useful outside of tests, and disabling these removes all compilation.

We can enable them via override in tests.
