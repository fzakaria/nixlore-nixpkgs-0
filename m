From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Wed, 04 Nov 2026 06:32:34 +0000
Message-ID: <569784.rc4464417255@nixpkgs.nixlore.dev>
In-Reply-To: <569784.rc4461396619@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.rc4461396619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4464417255
X-GitHub-Login: attilaolah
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

I've tried several different ways now, including just deleting the headroom directory, and that was not enough.

You would suggest patching the tests so any test cases that import files directly would do that from `$out`, right? I can give that a try, that seems like it might be a cleaner approach.
