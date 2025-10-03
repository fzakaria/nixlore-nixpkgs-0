From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Fri, 03 Oct 2025 20:20:28 +0000
Message-ID: <438672.rc2403256918@nixpkgs.nixlore.dev>
In-Reply-To: <438672.rc2390387435@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.rc2390387435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2403256918
X-GitHub-Login: nh2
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

@SomeoneSerge What exactly do you mean by "weird about splicing"?

In any case, it seems acceptable to me to do it this way for now to unbreak the package; if a different way is cleaner, we can still do that as a follow-up.
