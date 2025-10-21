From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: fix compilation when `doInstallCheck=false`
Date: Tue, 21 Oct 2025 14:34:55 +0000
Message-ID: <451261.rc2448592688@nixpkgs.nixlore.dev>
In-Reply-To: <451261.patch.a67f93993ee1@nixpkgs.nixlore.dev>
References: <451261@nixpkgs.nixlore.dev> <451261.patch.a67f93993ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451261#discussion_r2448592688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -82,6 +82,12 @@ buildPythonPackage rec {
>      "-Dpython-exe=${python.pythonOnBuildForHost.interpreter}"
>    ];
>  
> +  preConfigure = ''
> +    if [ -z "$doInstallCheck" ]; then
> +      mesonFlagsArray+=("-Dtests=disabled")
> +    fi
> +  '';

We cannot use finalAttrs here, can we?

Also I think we should add a short comment here to explain why this is needed.
