From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kloak: init at 0.5.6-1 + module init
Date: Wed, 29 Oct 2025 16:20:01 +0000
Message-ID: <456709.rc2474146169@nixpkgs.nixlore.dev>
In-Reply-To: <456709.patch.e628e668d6c1@nixpkgs.nixlore.dev>
References: <456709@nixpkgs.nixlore.dev> <456709.patch.e628e668d6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456709#discussion_r2474146169
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # The Makefile uses 'which' to check for pkg-config, but we don't need this check
> +    # since Nix guarantees pkg-config is available via nativeBuildInputs
> +    substituteInPlace Makefile \
> +      --replace-fail 'ifeq (, $(shell which $(PKG_CONFIG)))' 'ifeq (, )' \
> +      --replace-fail '$(error pkg-config not installed!)' ""
> +  '';
> +
> +  makeFlags = [ "all" ];

`all` is already a default Make target: https://www.gnu.org/software/make/manual/html_node/Standard-Targets.html
```suggestion
```
