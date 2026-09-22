From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask-glm: fixes
Date: Tue, 22 Sep 2026 04:07:33 +0000
Message-ID: <565343.rc4068371071@nixpkgs.nixlore.dev>
In-Reply-To: <565343.rc4066101486@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev> <565343.rc4066101486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343#discussion_r4068371071
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
> @@ -17,29 +23,39 @@
> [...]
> +  build-system = [
> +    setuptools_80
> +    setuptools-scm
> +  ];
>  
> -  build-system = [ setuptools-scm ];
> +  nativeBuildInputs = [
> +    writableTmpDirAsHomeHook

128 tests fail with `PermissionError: [Errno 13] Permission denied: '/homeless-shelter'`

If I move it to `nativeCheckInputs`, 108 tests fail for the same reason.
