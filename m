From: "filipkania" <filipkania@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limboole: init at 1.2
Date: Fri, 23 Oct 2026 13:59:18 +0000
Message-ID: <576007.rc4360331626@nixpkgs.nixlore.dev>
In-Reply-To: <576007.rc4360179092@nixpkgs.nixlore.dev>
References: <576007@nixpkgs.nixlore.dev> <576007.rc4360179092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576007#discussion_r4360331626
X-GitHub-Login: filipkania
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limboole/package.nix b/pkgs/by-name/li/limboole/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  preBuild = ''
> +    export CFLAGS="-O3 -DNDEBUG -DVERSION=${finalAttrs.version} -DLIMBOOLE_USE_LINGELING -I${lingeling}/include -DLIMBOOLE_USE_PICOSAT -I${picosat}/include/picosat -Wall"
> +    export LIBS="-llgl -lpicosat"
> +  '';
> +

Can confirm that this now works on both Darwin and Linux, thanks!
