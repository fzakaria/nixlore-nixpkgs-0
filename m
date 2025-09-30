From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Tue, 30 Sep 2025 08:50:17 +0000
Message-ID: <438672.rc2390387435@nixpkgs.nixlore.dev>
In-Reply-To: <438672.patch.758b83b18d21@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.patch.758b83b18d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2390387435
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
> @@ -22,71 +25,101 @@
> [...]
> +    gtest
>    ]
>    ++ lib.optionals cudaSupport [
>      autoAddDriverRunpath
>    ];
>  
> +  passthru.updateScript = gitUpdater { };
> +  passthru.pythonDeps = pythonDeps;

Passthru are weird about splicing... I wonder if the better choice would be to just add a `dev` output and use `propagatedBuildInputs` (`propagatedNativeBuildInputs` for `cuda_nvcc`)
