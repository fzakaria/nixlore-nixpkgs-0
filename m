From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Wed, 26 Aug 2026 16:52:18 +0000
Message-ID: <549345.rc3864882997@nixpkgs.nixlore.dev>
In-Reply-To: <549345.rc3791983504@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev> <549345.rc3791983504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#discussion_r3864882997
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-desktop/package.nix b/pkgs/by-name/bu/buzz-desktop/package.nix
> @@ -0,0 +1,345 @@
> [...]
> +        --replace-fail $'#[cfg(debug_assertions)]\nfn copy_agent_keys_between_stores' \
> +          $'#[cfg(any(debug_assertions, test))]\nfn copy_agent_keys_between_stores'
> +    '';
> +
> +    preBuild = ''
> +      export NIX_RUSTFLAGS="--remap-path-prefix=${darwinSrc}=/build/upstream --remap-path-prefix=$NIX_BUILD_TOP=/build ''${NIX_RUSTFLAGS:-}"
> +      export NIX_CFLAGS_COMPILE="-ffile-prefix-map=${darwinSrc}=/build/upstream -fdebug-prefix-map=${darwinSrc}=/build/upstream -fmacro-prefix-map=${darwinSrc}=/build/upstream -ffile-prefix-map=$NIX_BUILD_TOP=/build -fdebug-prefix-map=$NIX_BUILD_TOP=/build -fmacro-prefix-map=$NIX_BUILD_TOP=/build ''${NIX_CFLAGS_COMPILE:-}"
> +      unset \

Added a comment: these variables are unset so local release-signing credentials can never affect the Nix build.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting this reply. I reviewed it and accept responsibility for its contents.
