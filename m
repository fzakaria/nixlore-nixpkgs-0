From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.poise: init at 0.196.2
Date: Mon, 09 Nov 2026 09:45:03 +0000
Message-ID: <582909.rc4511344155@nixpkgs.nixlore.dev>
In-Reply-To: <582909.rc4507368422@nixpkgs.nixlore.dev>
References: <582909@nixpkgs.nixlore.dev> <582909.rc4507368422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582909#discussion_r4511344155
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/poise/package.nix b/pkgs/servers/home-assistant/custom-components/poise/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "poise-thermostat";
> +    tag = "v${version}";
> +    hash = "sha256-DTHuUDxcbiKEbYlJYuy3+C/b5JHaLTaDXcb/Fwxo7F8=";
> +  };
> +
> +  # The glue suite in tests/integration needs pytest-homeassistant-custom-component

Done the same way now (pytest-homeassistant-custom-component, home-assistant-frontend, pytest-freezer, plus the asyncio flags upstream passes on the CLI). Full suite runs: 2481 passed, 1 skipped; `tests/integration` is no longer excluded.
