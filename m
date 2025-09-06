From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightway: init at 0-unstable-2025-09-04
Date: Sat, 06 Sep 2025 12:21:02 +0000
Message-ID: <440535.rc2327196274@nixpkgs.nixlore.dev>
In-Reply-To: <440535.patch.34e35a0ca6c3@nixpkgs.nixlore.dev>
References: <440535@nixpkgs.nixlore.dev> <440535.patch.34e35a0ca6c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440535#discussion_r2327196274
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightway/package.nix b/pkgs/by-name/li/lightway/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cargoDepsName = "lightway";
> +
> +  cargoBuildFlags = lib.cli.toGNUCommandLine { } {
> +    features = lib.optionals stdenv.hostPlatform.isLinux [
> +      "io-uring"
> +    ];
> +  };
> +

There's two `fuzz_parse_{frame,header}`. These probably shouldn't be part of the output.

Maybe gate it upstream behind a feature flag not in the default set, and in the meantime remove it in a `postInstall`?
