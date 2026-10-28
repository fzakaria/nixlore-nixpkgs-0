From: "kiriwalawren" <kiriwalawren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Wed, 28 Oct 2026 20:51:47 +0000
Message-ID: <577983.rc4405953564@nixpkgs.nixlore.dev>
In-Reply-To: <577983.rc4399223168@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.rc4399223168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4405953564
X-GitHub-Login: kiriwalawren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maintainerr/package.nix b/pkgs/by-name/ma/maintainerr/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    # The environment mirrors upstream's docker/start.sh and Dockerfile:
> +    # npm_package_version is how the app reports its own version, and io_uring
> +    # is disabled as a workaround for https://github.com/libuv/libuv/pull/4141
> +    makeWrapper ${lib.getExe nodejs} $out/bin/maintainerr \
> +      --chdir $out/lib/maintainerr/apps/server \
> +      --add-flags dist/main.js \
> +      --set NODE_ENV production \
> +      --set npm_package_version ${finalAttrs.version} \

Done.
