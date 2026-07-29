From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.jisho-kanji-stroke-order: init at 1.1.3
Date: Wed, 29 Jul 2026 20:23:08 +0000
Message-ID: <544612.rc3677792784@nixpkgs.nixlore.dev>
In-Reply-To: <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev> <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612#discussion_r3677792784
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix b/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "soleuniverse101";
> +    repo = "anki-jisho-strokes";
> +    rev = "b77e0d62173784558c6c08aa972d3727d811b01e";
> +    hash = "sha256-qtZa3AyMJ/Ndni5IpT3bLsFy5W1EluuAtxRpT9cohDk=";
> +  };
> +
> +  kanjivg = fetchzip {

It would be better to use `fetchFromGitHub` for this instead of pulling a harder to audit and update release zip. nix-update has support for sub-packages: https://github.com/Mic92/nix-update/#subpackages
