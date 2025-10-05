From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: init at 2.2.1, python3Packages.wgpu-py: 0.23.0 -> 0.25.0
Date: Sun, 05 Oct 2025 05:46:24 +0000
Message-ID: <448620.rc2404297956@nixpkgs.nixlore.dev>
In-Reply-To: <448620.patch.372b1b3f23c9@nixpkgs.nixlore.dev>
References: <448620@nixpkgs.nixlore.dev> <448620.patch.372b1b3f23c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448620#discussion_r2404297956
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    (wgpu-py.overrideAttrs { doInstallCheck = false; })
> +  ];
> +
> +  # flaky timing and / or interrupt based tests
> +  disabledTests = [ "test_offscreen_event_loop" ];
> +  disabledTestPaths = [ "tests/test_loop.py" ];
> +
> +  pythonImportsCheck = [ "rendercanvas" ];

need to add a meta
