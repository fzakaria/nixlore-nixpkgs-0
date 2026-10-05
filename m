From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Mon, 05 Oct 2026 23:32:48 +0000
Message-ID: <570661.rc4189951305@nixpkgs.nixlore.dev>
In-Reply-To: <570661.patch.efcf3c9c25be@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev> <570661.patch.efcf3c9c25be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#discussion_r4189951305
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -1,125 +1,60 @@
> [...]
> -    preBuild = null;
> -  };
> -
> -  buildInputs = [
> -    taglib
> -    zlib
> +assert lib.warnIf (plugins != null)
> +  "navidrome's 'plugins' input has been depercated. Please use `navidrome.withPlugins (p: [ p.audiomuseai ])` to select plugins"

depercated -> deprecated
