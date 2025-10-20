From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 19:11:34 +0000
Message-ID: <453948.rc2445876098@nixpkgs.nixlore.dev>
In-Reply-To: <453948.patch.168125e35245@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.patch.168125e35245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2445876098
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopro-tool/package.nix b/pkgs/by-name/go/gopro-tool/package.nix
> @@ -5,8 +5,15 @@
> [...]
> -}:
> +}@args:
> +
> +let
> +  vlc = args.vlc.overrideAttrs (old: {
> +    buildInputs = old.buildInputs ++ [ x264 ];
> +  });
> +in

😢

(Already present, not a blocker.)
