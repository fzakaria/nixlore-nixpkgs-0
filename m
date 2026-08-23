From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redisjson: init at 8.10.0; redistimeseries: init at 8.10.1
Date: Sun, 23 Aug 2026 23:43:48 +0000
Message-ID: <525226.rc3839917813@nixpkgs.nixlore.dev>
In-Reply-To: <525226@nixpkgs.nixlore.dev>
References: <525226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525226#discussion_r3839917813
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisbloom/package.nix b/pkgs/by-name/re/redisbloom/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  makeFlags = [
> +    # Force building shared libray
> +    "SO_LD_FLAGS=-shared"
> +    # Some modules require an extra platform mapping.
> +    # https://github.com/redis/redis/blob/65401042dc6105eac649dfc3b52eadb3fbb852a2/modules/common.mk#L8-L12
> +    "ARCH=${
> +      with stdenv.hostPlatform;

we should map this as a check to meta.platforms
