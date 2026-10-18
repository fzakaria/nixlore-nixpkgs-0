From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nora caching proxy
Date: Sun, 18 Oct 2026 17:30:48 +0000
Message-ID: <572563.rc4307982816@nixpkgs.nixlore.dev>
In-Reply-To: <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
References: <572563@nixpkgs.nixlore.dev> <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572563#discussion_r4307982816
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nora/package.nix b/pkgs/by-name/no/nora/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  cargoHash = "sha256-q4Y4IOLM+NCo232AeMmR93zMeEKgxoePfrup/dA6giA=";
> +
> +  postPatch = ''
> +    ${gnused}/bin/sed -i '/"fuzz"/d' Cargo.toml
> +  '';
> +
> +  preCheck = ''
> +    rm -rf target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/build/

I didn't understand this line until I searched in Nixpkgs for other instances of it, a comment would be nice (perhaps similar to [here](https://github.com/NixOS/nixpkgs/blob/548097397d8ad3e62a4080e9ef9a0ee143e742ef/pkgs/by-name/mi/mistral-rs/package.nix#L211)).
