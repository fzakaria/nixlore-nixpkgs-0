From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 30 Aug 2026 15:20:20 +0000
Message-ID: <541813.rc3889747600@nixpkgs.nixlore.dev>
In-Reply-To: <541813.patch.511eba40381d@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.patch.511eba40381d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3889747600
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh b/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh
> @@ -0,0 +1,27 @@
> [...]
> +  echo "Executing installPhase"
> +
> +  runHook preInstall
> +
> +  mkdir -p "$out"/share
> +  buildDir="$(mktemp -d)"
> +
> +  find . -type f -name "*.wasm" -exec cp \{\} "$buildDir/plugin.wasm" \;

```suggestion
  find . -type f -name "*.wasm" -exec cp {} "$buildDir/plugin.wasm" \;
```
