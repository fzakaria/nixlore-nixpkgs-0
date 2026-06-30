From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitops: init at 1.15.0
Date: Tue, 30 Jun 2026 05:27:09 +0000
Message-ID: <536838.rc3496379539@nixpkgs.nixlore.dev>
In-Reply-To: <536838.patch.d7524656d6ff@nixpkgs.nixlore.dev>
References: <536838@nixpkgs.nixlore.dev> <536838.patch.d7524656d6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536838#discussion_r3496379539
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitops/package.nix b/pkgs/by-name/ki/kitops/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/kitops $out/bin/kit
> +  '';
> +
> +  # The testing/ integration suite requires network access.
> +  doCheck = false;

I think you can run some tests.

I experiment your code
https://github.com/NixOS/nixpkgs/commit/306877526975300e90557bac23910f25ea105c07

and seems to build and test fine on linux
https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28413169208/job/84217078186

Though, I use (strongly discouraged for standard go packgae) `checkPhase` instead of `checkFlags`.
