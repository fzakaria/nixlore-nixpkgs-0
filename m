From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Mon, 03 Aug 2026 16:04:10 +0000
Message-ID: <536261.rc3705654287@nixpkgs.nixlore.dev>
In-Reply-To: <536261.rc3650454387@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev> <536261.rc3650454387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#discussion_r3705654287
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdrive/package.nix b/pkgs/by-name/kd/kdrive/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    "-Wno-dev"
> +    # Original options from upstream.
> +    # NOTE: we explicitly don't set CMAKE_BUILD_TYPE nor CMAKE_INSTALL_PREFIX here since they are already added by
> +    #       nixpkgs' cmake build environment.
> +    "-DQT_FEATURE_neon=OFF"
> +    "-DKDRIVE_THEME_DIR=${finalAttrs.src}/infomaniak"
> +    # Disables unit tests. Requires cppunit.
> +    # TODO: enable?

@SuperSandro2000 Do you want us to remove these comments and explain that tests rely on network instead, hence they are disabled?
