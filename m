From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 05 Oct 2026 10:50:26 +0000
Message-ID: <569784.rc4183161057@nixpkgs.nixlore.dev>
In-Reply-To: <569784.r5413314786@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.r5413314786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4183161057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/headroom-ai/default.nix b/pkgs/development/python-modules/headroom-ai/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +    export HEADROOM_ALLOWED_BASE_URLS=httpbin.org,api.deepseek.com,opencode.ai
> +
> +    # Use LiteLLM's bundled price map; the test sandbox has no network access.
> +    export LITELLM_LOCAL_MODEL_COST_MAP=True
> +
> +    # Pytest imports the source tree first, so expose maturin's built extension from the wheel.
> +    # Extract the full wheel because the extension's platform-specific filename is not stable across targets.
> +    unzip -o "$dist"/*.whl -d .

Normally we just rm the source directory not containing the native objects
