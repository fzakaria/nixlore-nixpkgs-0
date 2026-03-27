From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chains: init at 1.6.3
Date: Fri, 27 Mar 2026 03:27:21 +0000
Message-ID: <503561.rc2998783224@nixpkgs.nixlore.dev>
In-Reply-To: <503561.rc2998610198@nixpkgs.nixlore.dev>
References: <503561@nixpkgs.nixlore.dev> <503561.rc2998610198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503561#discussion_r2998783224
X-GitHub-Login: UlyssesZh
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

If the purpose of using `curlMinimal` is to save space, I don't think it is appropriate. Because `curl` is far more widely used in nixpkgs, it is high chance that the user already has `curl` installed but not `curlMinimal`.
