From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: init at 1.7.0
Date: Mon, 17 Nov 2025 14:43:18 +0000
Message-ID: <462564.rc2534361279@nixpkgs.nixlore.dev>
In-Reply-To: <462564.patch.dd97d6d4a55e@nixpkgs.nixlore.dev>
References: <462564@nixpkgs.nixlore.dev> <462564.patch.dd97d6d4a55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462564#discussion_r2534361279
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "autobrr";
> +    repo = "qui";
> +    tag = "v${version}";
> +    hash = "sha256-CbPdngskDCAAhmsj5DPdnviZSWM0bO13Pbe7wRwaNaw=";
> +  };
> +
> +  qui-web = stdenvNoCC.mkDerivation {

You can put this into `buildGoModule` (or `buildGoModule` `passthru`) and reference with `finalAttrs`, and it will become overridable
