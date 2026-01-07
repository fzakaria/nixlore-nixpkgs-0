From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Wed, 07 Jan 2026 20:28:24 +0000
Message-ID: <428206.rc2669976717@nixpkgs.nixlore.dev>
In-Reply-To: <428206.rc2658465165@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev> <428206.rc2658465165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2669976717
X-GitHub-Login: SuperSandro2000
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

Can we use patchelf with IIRC --add-needed or similar (cannot remember the exact flag)? That would be cleaner and would not pollute programs execed by this one.
