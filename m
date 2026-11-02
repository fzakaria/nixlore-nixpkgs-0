From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Mon, 02 Nov 2026 02:16:32 +0000
Message-ID: <581031.rc4438379068@nixpkgs.nixlore.dev>
In-Reply-To: <581031.patch.c224ca9b47c2@nixpkgs.nixlore.dev>
References: <581031@nixpkgs.nixlore.dev> <581031.patch.c224ca9b47c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031#discussion_r4438379068
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    git
> +    python3
> +  ];
> +
> +  # Upstream CI also skips the timing-bound tests on macOS.
> +  doCheck = !stdenv.hostPlatform.isDarwin;

Question: upstream CI on macOS runs every test except `tests/stitch.rs`. Do the others not work under Nix on Darwin? It doesn't affect how the package works, so LGTM either way.
