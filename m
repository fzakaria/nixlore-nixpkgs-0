From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zed-editor: 1.3.6 -> 1.25.3
Date: Sat, 24 Oct 2026 14:07:13 +0000
Message-ID: <578246.rc4367364387@nixpkgs.nixlore.dev>
In-Reply-To: <578246.rc4367354733@nixpkgs.nixlore.dev>
References: <578246@nixpkgs.nixlore.dev> <578246.rc4367354733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578246#discussion_r4367364387
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -175,6 +173,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      libGL
>      libx11
>      libxext
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # required by installPhase
> +    git

Also actually we _do_ want `git`, not `gitMinimal`, otherwise we lose macOS keychain support
