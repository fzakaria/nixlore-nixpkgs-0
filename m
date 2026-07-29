From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Wed, 29 Jul 2026 01:59:24 +0000
Message-ID: <541813.rc3670420802@nixpkgs.nixlore.dev>
In-Reply-To: <541813.rc3670054840@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.rc3670054840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3670420802
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/hooks/install-hook.sh b/pkgs/by-name/na/navidrome/plugins/hooks/install-hook.sh
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # Go plugins are built using go install which lands in $GOPATH/bin without
> +  # .wasm extension
> +  if [ -n "${GOPATH-}" ] && [ -d "${GOPATH-}/bin" ]; then
> +    find "${GOPATH}/bin/" -type f -exec cp \{\} "$buildDir/plugin.wasm" \;
> +  else
> +    find . -type f -name "*.wasm" -exec cp \{\} "$buildDir/plugin.wasm" \;
> +  fi

Hmmm I’m having a hard time figuring out how that would work without duplicating the hook. Open to ideas like a find plugin method or something but not sure how that would work. Thanks
