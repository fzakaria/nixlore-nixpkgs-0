From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Fri, 09 Jan 2026 03:37:22 +0000
Message-ID: <428206.rc2674706246@nixpkgs.nixlore.dev>
In-Reply-To: <428206.rc2658465165@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev> <428206.rc2658465165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2674706246
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
> @@ -0,0 +1,247 @@
> [...]
> +
> +      mkdir -p $out/share/icons/hicolor/scalable/apps
> +      cp ${branding}/app-icons/graphite.svg $out/share/icons/hicolor/scalable/apps/
> +    '';
> +
> +    postFixup = ''
> +      wrapProgram "$out/bin/graphite" \
> +        --prefix LD_LIBRARY_PATH : "${libraryPath}" \

Took a long time to debug but I got it working.
Last time I tried this I didn't consider the order of elements in RUNPATH.
