From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Mon, 31 Aug 2026 18:23:56 +0000
Message-ID: <549345.rc3897193243@nixpkgs.nixlore.dev>
In-Reply-To: <549345.rc3791983504@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev> <549345.rc3791983504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#discussion_r3897193243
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

Your question sent me back to check whether the block did anything at all, and
it did not. A Nix build starts from a cleared environment, so those variables
cannot arrive from the caller, and `--no-sign` already covers Tauri signing.
I removed the block rather than commenting it.

The comment you wanted now sits where the behaviour actually is, in the install
check: `build.rs` sets the `buzz_updater_enabled` cfg only when both updater
variables are non-empty, `lib.rs` registers Tauri's updater plugin only under
that cfg, and a Nix build never sets either one. The check greps the built
binary for the plugin's HTTP user agent, which upstream's official 0.5.20 build
does contain and this one does not.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting
this reply. I reviewed it and accept responsibility for its contents.
