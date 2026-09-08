From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: cleanup, fix cuda build
Date: Tue, 08 Sep 2026 06:59:46 +0000
Message-ID: <561033.rc3955182708@nixpkgs.nixlore.dev>
In-Reply-To: <561033.patch.c7c8399010c3@nixpkgs.nixlore.dev>
References: <561033@nixpkgs.nixlore.dev> <561033.patch.c7c8399010c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561033#discussion_r3955182708
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
> @@ -1,47 +1,95 @@
> [...]
>    metis,
> -  runTests ? false,
> +  suitesparse,
> +
> +  # passthru
> +  nix-update-script,
> +
>    enableStatic ? stdenv.hostPlatform.isStatic,

Is this going to be a potential problem with how `effectiveStdenv` is defined if `cudaSupport` is set?
