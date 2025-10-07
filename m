From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlink: fix build on darwin
Date: Tue, 07 Oct 2025 16:56:30 +0000
Message-ID: <433166.rc2411281134@nixpkgs.nixlore.dev>
In-Reply-To: <433166.patch.2efb4f73f15b@nixpkgs.nixlore.dev>
References: <433166@nixpkgs.nixlore.dev> <433166.patch.2efb4f73f15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433166#discussion_r2411281134
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlink/package.nix b/pkgs/by-name/wl/wlink/package.nix
> @@ -21,12 +22,15 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-Hv+W8yFw6zAKwrV6gf9fWOkR/LFNgAD7WwQsHBqTnPI=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];

I assume this needs to be `(!isDarwin)`?
