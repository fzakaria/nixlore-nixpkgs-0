From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tine-outliner: init at 0.8.1
Date: Tue, 27 Oct 2026 20:07:15 +0000
Message-ID: <579655.rc4393563781@nixpkgs.nixlore.dev>
In-Reply-To: <579655.rc4390826418@nixpkgs.nixlore.dev>
References: <579655@nixpkgs.nixlore.dev> <579655.rc4390826418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579655#discussion_r4393563781
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine/package.nix b/pkgs/by-name/ti/tine/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  tauriBuildFlags = [ "--no-bundle" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/tine $out/bin/

Sometimes you need to specifically tell cargo to only build specific packages to install.

I downloaded your derivation, and you can just remove the installPhase entirely.
