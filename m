From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.poise: init at 0.196.2
Date: Wed, 04 Nov 2026 15:52:30 +0000
Message-ID: <582909.rc4469824343@nixpkgs.nixlore.dev>
In-Reply-To: <582909.rc4468569091@nixpkgs.nixlore.dev>
References: <582909@nixpkgs.nixlore.dev> <582909.rc4468569091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582909#discussion_r4469824343
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/poise/package.nix b/pkgs/servers/home-assistant/custom-components/poise/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "poise-thermostat";
> +    tag = "v${version}";
> +    hash = "sha256-DTHuUDxcbiKEbYlJYuy3+C/b5JHaLTaDXcb/Fwxo7F8=";
> +  };
> +
> +  # The test suite needs pytest-homeassistant-custom-component and a built

I did try it: every test errors during fixture setup with the packaged pytest 9.1.1 (`assert not self._finalizers` in `FixtureDef.execute`), including the pure unit tests, so the checks stay off with a comment. Happy to follow up if you know of a workaround.
