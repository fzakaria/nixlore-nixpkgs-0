From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Fri, 11 Sep 2026 12:33:49 +0000
Message-ID: <559907.rc3989145829@nixpkgs.nixlore.dev>
In-Reply-To: <559907.rc3951491765@nixpkgs.nixlore.dev>
References: <559907@nixpkgs.nixlore.dev> <559907.rc3951491765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559907#discussion_r3989145829
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +    mkdir -p "$testRoot"
> +    cp -r "$sitePackages/inverse_covariance" "$testRoot/"
> +    cp -r inverse_covariance/tests "$testRoot/tests"
> +    cp -r inverse_covariance/profiling/tests "$testRoot/profiling-tests"
> +    chmod -R +w "$testRoot"
> +
> +    export PYTHONPATH="$testRoot:$PYTHONPATH"
> +    cd "$testRoot"

Thanks, I still have to copy out the tests, since they live inside the package source, but the code is much simpler now that I remove the package source instead of rebuilding an alternative tree elsewhere. 🎉
