From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.stable: 2.31.4 -> 2.34.6
Date: Mon, 30 Mar 2026 22:17:03 +0000
Message-ID: <505121.rc3012466407@nixpkgs.nixlore.dev>
In-Reply-To: <505121@nixpkgs.nixlore.dev>
References: <505121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505121#discussion_r3012466407
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/system-manager/package.nix b/pkgs/by-name/sy/system-manager/package.nix
> @@ -41,6 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      #
>      # https://nix.dev/manual/nix/2.24/command-ref/new-cli/nix3-profile#profiles
>      export NIX_STATE_DIR=$TMPDIR
> +
> +    # Nix needs a writable home for its cache directory (~/.cache/nix).
> +    export HOME=$TMPDIR/home
> +    mkdir -p "$HOME"

Could we use writableTmpDirAsHomeHook for this? I'm pretty sure this won't build without a sandbox.
