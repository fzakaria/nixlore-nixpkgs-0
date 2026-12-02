From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Wed, 02 Dec 2026 04:19:39 +0000
Message-ID: <589464.rc4764687871@nixpkgs.nixlore.dev>
In-Reply-To: <589464.rc4738446541@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.rc4738446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4764687871
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sparta-solver/default.nix b/pkgs/development/python-modules/sparta-solver/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  build-system = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    apple-sdk_15
> +  ];

Yes you were correct, removing `apple-sdk` works fine.
