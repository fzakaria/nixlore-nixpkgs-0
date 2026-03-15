From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 0-unstable-2026-01-27 -> 0-unstable-2026-03-13
Date: Sun, 15 Mar 2026 12:54:22 +0000
Message-ID: <488364.rc2936705450@nixpkgs.nixlore.dev>
In-Reply-To: <488364.patch.ddc2300e739d@nixpkgs.nixlore.dev>
References: <488364@nixpkgs.nixlore.dev> <488364.patch.ddc2300e739d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488364#discussion_r2936705450
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
> @@ -129,70 +71,114 @@ let
> [...]
> +      find $out -mindepth 1 -delete
> +      strip ./Release/*.so*
> +      mv ./Release/* $out/
> +      find "./Resources/locales" -maxdepth 1 -type f ! -name 'en-US.pak' -delete
> +      mv ./Resources/* $out/
> +      mv ./include $out/
> +
> +      cat ./CREDITS.html | ${xz}/bin/xz -9 -e -c > $out/CREDITS.html.xz

non-blocking since cross seems broken anyways at an earlier stage, but if you ever want to have functioning cross builds, you should really add `xz` to nativeBuildInputs and use the tool from $PATH. That way, the correct tool is being selected then.
