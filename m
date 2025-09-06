From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightway: init at 0-unstable-2025-09-04
Date: Sat, 06 Sep 2025 12:35:14 +0000
Message-ID: <440535.rc2327240086@nixpkgs.nixlore.dev>
In-Reply-To: <440535.rc2327196274@nixpkgs.nixlore.dev>
References: <440535@nixpkgs.nixlore.dev> <440535.rc2327196274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440535#discussion_r2327240086
X-GitHub-Login: dustyhorizon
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

thanks for the feedback, added `--package lightway-{server,client}` for a more concise build
