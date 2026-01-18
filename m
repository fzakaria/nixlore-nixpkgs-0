From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chess-tui: 2.0.0 -> 2.3.0
Date: Sun, 18 Jan 2026 19:58:13 +0000
Message-ID: <481227.rc2702683673@nixpkgs.nixlore.dev>
In-Reply-To: <481227.patch.74b4fca5b2ae@nixpkgs.nixlore.dev>
References: <481227@nixpkgs.nixlore.dev> <481227.patch.74b4fca5b2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481227#discussion_r2702683673
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chess-tui/package.nix b/pkgs/by-name/ch/chess-tui/package.nix
> @@ -1,31 +1,41 @@
> [...]
> +  # alsa-lib is required for the alsa-sys. alsa-lib does not compile on darwin
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
> +  # bindgenHook is required for coreaudio-sys on darwin
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];
> +
>    nativeBuildInputs = [ pkg-config ];
> +
>    PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";

```suggestion

  passthru.updateScript = nix-update-script { };

```
