From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian-headless: init at 0.0.3
Date: Sat, 28 Mar 2026 12:50:09 +0000
Message-ID: <495287.rc3004798319@nixpkgs.nixlore.dev>
In-Reply-To: <495287.patch.fc5d462b182c@nixpkgs.nixlore.dev>
References: <495287@nixpkgs.nixlore.dev> <495287.patch.fc5d462b182c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495287#discussion_r3004798319
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pnpmConfigHook
> +    pnpm # At least required by pnpmConfigHook, if not other (custom) phases
> +  ];
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 3;
> +    hash = "sha256-b69b55e9261d05fb7c4c0ec82f6dc2b6af81b359";

It's very strange to have the same hash for both package and pnpm dependencies
