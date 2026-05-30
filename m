From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 21:13:52 +0000
Message-ID: <461881.rc3329331403@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3329322999@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3329322999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329331403
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +    fi
> +  '';
> +
> +  patches = [
> +    # APPLE branch hardcodes INSTALL_BUNDLE=full (bundles Qt via fixup_bundle,
> +    # conflicting with nixpkgs' wrapped Qt); force nodeps.
> +    ./mac.patch
> +  ];

Begs the question, how _should_ it work on win32? Surely a nix-built windows package should still use other nix packages for its libraries, just like on Linux and Darwin?
