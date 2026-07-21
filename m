From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: init at 0.1.0
Date: Tue, 21 Jul 2026 19:59:14 +0000
Message-ID: <492119.rc3625309222@nixpkgs.nixlore.dev>
In-Reply-To: <492119.patch.80a55a04362e@nixpkgs.nixlore.dev>
References: <492119@nixpkgs.nixlore.dev> <492119.patch.80a55a04362e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492119#discussion_r3625309222
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  cargoHash = "sha256-RXWeZT9c1lSVrz4J0XdxOmLmYtzwJgIQlXrvwGvkB78=";
> +
> +  buildAndTestSubdir = "upki";
> +
> +  # upki uses inta_cmd to run some integration tests
> +  # It needs some help to find the binary to run
> +  preCheck = ''
> +    export CARGO_BIN_EXE_upki="$(pwd)"/target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/upki

I couldn't replicate the error -- removing this still works on my x86_64-linux machine. I even set the variable to a garbage path with no issues.
