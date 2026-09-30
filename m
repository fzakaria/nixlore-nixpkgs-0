From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojave-gtk-theme: reinit at 2024-11-15
Date: Wed, 30 Sep 2026 12:27:26 +0000
Message-ID: <568456.rc4144542287@nixpkgs.nixlore.dev>
In-Reply-To: <568456.patch.3729990b4b3b@nixpkgs.nixlore.dev>
References: <568456@nixpkgs.nixlore.dev> <568456.patch.3729990b4b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568456#discussion_r4144542287
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojave-gtk-theme/package.nix b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +      # Replace duplicate files with soft links to the first file in each
> +      # set of duplicates, reducing the installed size in about 53%
> +      jdupes --quiet --link-soft --recurse $out/share
> +
> +      runHook postInstall
> +    '';
> +
> +    passthru.updateScript = gitUpdater { };

Suggestion for follow-up: switch to `nix-update-script`
