From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 22:43:59 +0000
Message-ID: <503470.rc2991499859@nixpkgs.nixlore.dev>
In-Reply-To: <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2991499859
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      "--disable-legacy-profile-creation"
> +
> +      # configs in browser/config/mozconfigs/mullvad-browser
> +      "--with-user-appdir=mullvad"
> +
> +      # common configs in mozconfig-linux-x86_64 and similar
> +      "--disable-strip"
> +      "--disable-install-strip"

`enableDebugSymbols` (inherited from `buildMozillaMach`) in the `override` can replace this, and automatically handles things like `splitDebugInfo`.
