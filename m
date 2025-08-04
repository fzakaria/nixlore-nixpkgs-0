From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sideswap: init updateScript, 1.8.0 -> 1.8.2
Date: Mon, 04 Aug 2025 17:37:05 +0000
Message-ID: <430117.rc2252190519@nixpkgs.nixlore.dev>
In-Reply-To: <430117.patch.e4e086d774b1@nixpkgs.nixlore.dev>
References: <430117@nixpkgs.nixlore.dev> <430117.patch.e4e086d774b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430117#discussion_r2252190519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideswap/update-libsideswap-client.sh b/pkgs/by-name/si/sideswap/update-libsideswap-client.sh
> @@ -0,0 +1,26 @@
> [...]
> +
> +mainversion="$(nix-instantiate --eval -E "with import ./. {}; sideswap.version" | tr -d '"')"
> +
> +# Update the comment in libsideswap-client.nix.
> +sed -i "s@sideswapclient/blob/v[^\/]+/deploy@sideswapclient/blob/v${mainversion}/deploy@" $libfile
> +
> +# Find libsideswap_client commit used in sideswap/deploy/build_linux.sh.
> +libversion=$(curl --show-error --silent "https://raw.githubusercontent.com/sideswap-io/sideswapclient/refs/tags/v${mainversion}/deploy/build_linux.sh" | grep -A 1 'pushd sideswap_rust' | grep 'git checkout' | sed 's/git checkout //')

```suggestion
libversion=$(curl --show-error --silent ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} "https://raw.githubusercontent.com/sideswap-io/sideswapclient/refs/tags/v${mainversion}/deploy/build_linux.sh" | grep -A 1 'pushd sideswap_rust' | grep 'git checkout' | sed 's/git checkout //')
```
