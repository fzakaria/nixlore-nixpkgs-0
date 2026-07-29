From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Wed, 29 Jul 2026 00:12:50 +0000
Message-ID: <541813.rc3670054840@nixpkgs.nixlore.dev>
In-Reply-To: <541813.r4802901216@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.r4802901216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3670054840
X-GitHub-Login: RossSmyth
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

I would prefer to move this out of the hook and have it live in the go builder, but it's up to you TBH
