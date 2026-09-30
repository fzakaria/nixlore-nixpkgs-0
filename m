From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-gtk-theme: reinit at unstable-2021-06-08
Date: Wed, 30 Sep 2026 12:26:24 +0000
Message-ID: <568424.rc4144532403@nixpkgs.nixlore.dev>
In-Reply-To: <568424.patch.05588fa2199b@nixpkgs.nixlore.dev>
References: <568424@nixpkgs.nixlore.dev> <568424.patch.05588fa2199b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568424#discussion_r4144532403
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numix-gtk-theme/package.nix b/pkgs/by-name/nu/numix-gtk-theme/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    patchShebangs scripts
> +
> +    substituteInPlace Makefile \
> +      --replace-fail '$(DESTDIR)'/usr $out
> +
> +    # The GTK2 theme needs gtk-engine-murrine, which is no longer packaged.
> +    substituteInPlace scripts/utils.sh \
> +      --replace-fail 'assets gtk-2.0 metacity-1' 'assets metacity-1'

It'd be great if you could have it such that the gtk 2 stuff that needs gtk-engine-murrine was never built in the first place. Consider sending a patch upstream?
