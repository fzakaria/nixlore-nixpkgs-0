From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 05 Oct 2026 10:55:28 +0000
Message-ID: <569784.rc4183207681@nixpkgs.nixlore.dev>
In-Reply-To: <569784.rc4183161921@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.rc4183161921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4183207681
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/headroom-ai/default.nix b/pkgs/development/python-modules/headroom-ai/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +    # Use LiteLLM's bundled price map; the test sandbox has no network access.
> +    export LITELLM_LOCAL_MODEL_COST_MAP=True
> +
> +    # Pytest imports the source tree first, so expose maturin's built extension from the wheel.
> +    # Extract the full wheel because the extension's platform-specific filename is not stable across targets.
> +    unzip -o "$dist"/*.whl -d .
> +
> +    ${lib.optionalString stdenv.hostPlatform.isLinux ''

Ah, the reason I used interpolation is kind of silly: when I use `++`, my LSP suddenly decides not to apply syntax highlighting to the internal block any more :)

I'll need to fix the LSP.
