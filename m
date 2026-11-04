From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 7.0.0 -> 7.1.1
Date: Wed, 04 Nov 2026 21:52:48 +0000
Message-ID: <583310.rc4473812483@nixpkgs.nixlore.dev>
In-Reply-To: <583310.patch.98a99667c52b@nixpkgs.nixlore.dev>
References: <583310@nixpkgs.nixlore.dev> <583310.patch.98a99667c52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583310#discussion_r4473812483
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
> @@ -56,8 +55,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    chmod 700 "$HOME" "$XDG_CONFIG_HOME" "$XDG_CACHE_HOME" "$XDG_RUNTIME_DIR"
> +  '';
>    checkPhase = ''
> -    ctest --output-on-failure -E 'et-test\.LargeInputNoDeadlock'
> +    runHook preCheck
> +    # These tests require either an ordinary user/private-group filesystem
> +    # layout or process/PTY behavior unavailable in the Nix build sandbox.
> +    ctest --output-on-failure -E \

please instead use `ctestCheckHook` in `nativeCheckInputs`, specifying the list of disabled tests in `disabledTests`
