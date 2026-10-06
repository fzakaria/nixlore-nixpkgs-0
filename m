From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wusel: init of package and module
Date: Tue, 06 Oct 2026 12:36:18 +0000
Message-ID: <562467.rc4195301669@nixpkgs.nixlore.dev>
In-Reply-To: <562467.rc4173951215@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev> <562467.rc4173951215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467#discussion_r4195301669
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +      PKG=libnautilus-extension-4
> +  '';
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    pushd $src
> +
> +    # Native Nautilus extension (built in /tmp earlier — see preInstall)
> +    install -Dm755 /tmp/wusel-nautilus-build/libwusel-nautilus.so \

I have applied this for testing but it does not work, it's rather impossible in nixos to set -Dm6445 and I have reverted it into -Dm755. Looking at other similar packages they all have -Dm755.
