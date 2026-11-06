From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.poise: init at 0.196.2
Date: Fri, 06 Nov 2026 14:18:11 +0000
Message-ID: <582909.rc4493368792@nixpkgs.nixlore.dev>
In-Reply-To: <582909.rc4493274107@nixpkgs.nixlore.dev>
References: <582909@nixpkgs.nixlore.dev> <582909.rc4493274107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582909#discussion_r4493368792
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/poise/package.nix b/pkgs/servers/home-assistant/custom-components/poise/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "poise-thermostat";
> +    tag = "v${version}";
> +    hash = "sha256-DTHuUDxcbiKEbYlJYuy3+C/b5JHaLTaDXcb/Fwxo7F8=";
> +  };
> +
> +  # The suite errors in fixture setup with the pytest packaged here
> +  # (`assert not self._finalizers` in `FixtureDef.execute`), so it is not run.
> +  doCheck = false;

pytest9_0CheckHook works: 1932 passed, 1 skipped. The suite is enabled now; only `tests/integration` is excluded, since that glue suite needs pytest-homeassistant-custom-component plus the frontend wheel (upstream runs it as a separate CI job).
