From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Tue, 03 Nov 2026 22:50:18 +0000
Message-ID: <569784.rc4461396619@nixpkgs.nixlore.dev>
In-Reply-To: <569784.patch.fe5bb9f9110f@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.patch.fe5bb9f9110f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4461396619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
> @@ -0,0 +1,296 @@
> [...]
> +    export HEADROOM_ALLOWED_BASE_URLS=httpbin.org,api.deepseek.com,opencode.ai,api.githubcopilot.com
> +
> +    # Use LiteLLM's bundled price map; the test sandbox has no network access.
> +    export LITELLM_LOCAL_MODEL_COST_MAP=True
> +
> +    # The source package is needed by tests that load files directly by path.
> +    # Extract only maturin's platform-specific native module from the wheel.
> +    unzip -j "$dist"/*.whl 'headroom/_core.*' -d headroom

Does deleting the headroom directory in the current directory fix that? Then we should import from $out where the native module is, too.
