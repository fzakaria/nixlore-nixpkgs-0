From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sat, 01 Aug 2026 21:26:15 +0000
Message-ID: <541813.rc3696688229@nixpkgs.nixlore.dev>
In-Reply-To: <541813.rc3696589098@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.rc3696589098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3696688229
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh b/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh
> @@ -0,0 +1,27 @@
> [...]
> +  find . -type f -name "*.wasm" -exec cp \{\} "$buildDir/plugin.wasm" \;
> +
> +  cp manifest.json "$buildDir"
> +
> +  pushd "$buildDir"
> +
> +  zip --must-match \
> +    "$out/share/$pname.ndp" \

ah right I backed this out earlier because I updated the navidrome module to use bundleName in the symlink instead of having bundleName in the package recipe and also in the navidrome module. I'm pulling this back out of the plugin builder.
