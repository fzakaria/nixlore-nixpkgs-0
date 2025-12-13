From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fittrackee: fix build
Date: Sat, 13 Dec 2025 10:04:08 +0000
Message-ID: <466650.rc2616210788@nixpkgs.nixlore.dev>
In-Reply-To: <466650.rc2574828459@nixpkgs.nixlore.dev>
References: <466650@nixpkgs.nixlore.dev> <466650.rc2574828459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466650#discussion_r2616210788
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -22,6 +22,13 @@ python3Packages.buildPythonApplication rec {
>      python3Packages.poetry-core
>    ];
>  
> +  # The upstream project changed the behavior of the CLI when --set-admin and --set-role are used together.
> +  # Previously, it would raise an error, but now it issues a deprecation warning.
> +  # This patch updates the test assertion to expect the new deprecation warning message.
> +  postPatch = ''
> +    sed -i 's|"--set-admin and --set-role can not be used together."| "WARNING: --set-admin is deprecated. Please use --set-role option instead."|g' fittrackee/tests/users/test_users_commands.py

done
