From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 20:48:34 +0000
Message-ID: <461881.rc3329300780@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3329074956@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3329074956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329300780
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    hash = "sha256-TvVOjkUobYJD9itQYueELJX3wmecvEdCbJ0FinW2mL4=";
> +  };
> +
> +  /*
> +    Gated so it only pulls when you're on Darwin.
> +    Make sure the hash matches the one in CMakeLists!
> +  */
> +  sparkle = lib.mkIf (stdenv.hostPlatform.isDarwin) (fetchurl {

Why does this need gating? It'll only be lazily evaluated when it's referenced in the derivation inside the already gated darwin block that it's inserted into the build.
