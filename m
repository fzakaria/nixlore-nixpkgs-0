From: "screwys" <screwys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rufin: 0.12.5 -> 0.13.0
Date: Thu, 13 Aug 2026 20:20:50 +0000
Message-ID: <551447.rc3778810594@nixpkgs.nixlore.dev>
In-Reply-To: <551447.rc3778453657@nixpkgs.nixlore.dev>
References: <551447@nixpkgs.nixlore.dev> <551447.rc3778453657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551447#discussion_r3778810594
X-GitHub-Login: screwys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
> @@ -52,46 +52,35 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    if [ -z "$rufin_binary" ] || [ -z "$xtask_binary" ]; then
> +      echo "The Rufin or xtask build output is missing." >&2
> +      exit 1
> +    fi
> +    "$xtask_binary" install linux \
> +      --binary "$rufin_binary" \
> +      --destdir "$out" \
> +      --prefix /

Thanks, I didn't consider this
