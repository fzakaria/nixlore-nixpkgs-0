From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: fix compilation when `doInstallCheck=false`
Date: Sun, 02 Nov 2025 19:35:26 +0000
Message-ID: <451261.rc2484970529@nixpkgs.nixlore.dev>
In-Reply-To: <451261.rc2448592688@nixpkgs.nixlore.dev>
References: <451261@nixpkgs.nixlore.dev> <451261.rc2448592688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451261#discussion_r2484970529
X-GitHub-Login: uninsane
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

`buildPythonPackage` doesn't support `finalAttrs` otherwise yeah, the patch would have looked a lot cleaner if we could use that.
