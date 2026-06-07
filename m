From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Sun, 07 Jun 2026 21:25:43 +0000
Message-ID: <529095.rc3370112371@nixpkgs.nixlore.dev>
In-Reply-To: <529095.rc3369972585@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev> <529095.rc3369972585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#discussion_r3370112371
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
> @@ -29,25 +33,58 @@ buildGoModule (
> [...]
> +      jq
> +      advancecomp
> +    ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      export HOME=$(mktemp -d)

this is the symptom. Why does tinygo need a home dir. if I’m on the hook for supporting tiny go suddenly I need to understand the new things needed for it to work.
