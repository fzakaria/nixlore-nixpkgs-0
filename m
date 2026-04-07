From: "VojtechStep" <VojtechStep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raysession: 0.14.4 -> 0.18.0
Date: Tue, 07 Apr 2026 18:36:32 +0000
Message-ID: <500079.rc3047123951@nixpkgs.nixlore.dev>
In-Reply-To: <500079.rc3037231342@nixpkgs.nixlore.dev>
References: <500079@nixpkgs.nixlore.dev> <500079.rc3037231342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500079#discussion_r3047123951
X-GitHub-Login: VojtechStep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raysession/package.nix b/pkgs/by-name/ra/raysession/package.nix
> @@ -1,58 +1,78 @@
> [...]
>    postPatch = ''
>      # Fix installation path of xdg schemas.
> -    substituteInPlace Makefile --replace '$(DESTDIR)/' '$(DESTDIR)$(PREFIX)/'
> -    # Do not wrap an importable module with a shell script.
> +    substituteInPlace Makefile --replace-fail '$(DESTDIR)/' '$(DESTDIR)$(PREFIX)/'
> +    # Fix a shebang typo
> +    substituteInPlace src/bin/conf_testou.py \
> +      --replace-fail '#!/usr/bin env' '#!/usr/bin/env'

I opened https://github.com/Houston4444/RaySession/pull/288 for both this and the `chmod +x`s below. I don't think it's worth waiting for upstream to merge those changes before merging this PR though.
