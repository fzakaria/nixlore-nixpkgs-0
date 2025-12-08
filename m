From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver_6: various fixes and improvements (see individual commits)
Date: Mon, 08 Dec 2025 08:55:57 +0000
Message-ID: <468844.rc2597657887@nixpkgs.nixlore.dev>
In-Reply-To: <468844.rc2596801385@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev> <468844.rc2596801385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844#discussion_r2597657887
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
> @@ -50,6 +49,24 @@ python3Packages.buildPythonPackage {
> [...]
> +    "tests/pytests/test_tls.py"
> +  ];
> +
> +  disabledTests = [
> +    # FileNotFoundError: [Errno 2] No such file or directory: '/tmp/pytest-kresd-portdir/11076'
> +    "test_proxy_random_close"
> +    "test_proxy_rehandshake_tls12"
> +  ];

Wait, this is weird.  pytests don't even belong to the -manager part, and I didn't want to enable them in the core package anyway, as they're too problematic to run them downstream.
