From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 24 Jan 2026 17:33:12 +0000
Message-ID: <479368.rc2724417257@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2702067863@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2702067863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2724417257
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +        update "x86_64-linux" \
> +          "$(launcherJq '.download_url.linux.amd64.sha256')" \
> +          "$(launcherJq '.download_url.linux.amd64.url')"
> +
> +        update "aarch64-darwin" \
> +          "$(launcherJq '.download_url.darwin.arm64.sha256')" \
> +          "$(launcherJq '.download_url.darwin.arm64.url')"

@liquidnya I committed your update script here with a few modifications:
- dropped `--pure` as I was getting this error:
```console
copying path '/nix/store/clv1pd90ggci9f92dqss3kyixfw70lh6-stdenv-darwin' from 'https://cache.nixos.org'...
error: derivation '/nix/store/vs0vy1gyjj1j462y08kziligxlm88a9s-source.drv' requested impure path '/bin/sh', but it was not in allowed-impure-host-deps
update-source-version: error: Couldn't figure out new hash of 'hytale-launcher.src'!
```
- used `$UPDATE_NIX_OLD_VERSION`
- remove unused `man` and `less` from the shell's packages
- fix shellchecks lints
- remove `--source-key` after removing `unwrapped` derivation

Please let me know if you want to change anything on it.
