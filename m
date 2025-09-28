From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sun, 28 Sep 2025 02:40:02 +0000
Message-ID: <433247.rc2384444743@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2384435312@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2384435312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2384444743
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,287 @@
> [...]
> +
> +    env = {
> +      NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
> +    };
> +
> +    cmakeFlags = [ (lib.cmakeFeature "Python_ROOT_DIR" "${pythonBuildEnv}") ];
> +
> +    separateDebugInfo = true;

At some point I was getting instability in the bindings due to bad codegen, the debug info helped to troubleshoot. I can remove this now that we're no longer encountering those issues, if you'd like?
