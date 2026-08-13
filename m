From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Thu, 13 Aug 2026 12:28:35 +0000
Message-ID: <548582.rc3775309781@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3768104172@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3768104172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3775309781
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -131,14 +131,13 @@ buildPythonPackage (finalAttrs: {
>      "test_hyp0f1_gh5764"
>      "test_simple_det_shapes_real_complex"
>    ]
> -  ++ lib.optionals (python.isPy311) [
> +  ++ lib.optionals python.isPy312 [
> +    # AssertionError: Not equal to tolerance rtol=1e-07, atol=2e-09
> +    "test_support_moments_sample"

Nice, I removed the commit here now.
