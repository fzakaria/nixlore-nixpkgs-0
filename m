From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chains: init at 1.6.3
Date: Fri, 27 Mar 2026 22:13:18 +0000
Message-ID: <503561.rc3003479598@nixpkgs.nixlore.dev>
In-Reply-To: <503561.rc2998610198@nixpkgs.nixlore.dev>
References: <503561@nixpkgs.nixlore.dev> <503561.rc2998610198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503561#discussion_r3003479598
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lua-https/default.nix b/pkgs/development/lua-modules/lua-https/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [
> +    lua
> +    curl

> If the purpose of using curlMinimal is to save space

curl is only used at compile time since it's in `nativeBuildInputs`, it has no effect on the size of the output.  Considering `curlMinimal` is smaller than `curl`, it would take less time to download from cache when building, that's why I prefer it over `curl`.
