From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 19:09:36 +0000
Message-ID: <453948.rc2445872583@nixpkgs.nixlore.dev>
In-Reply-To: <453948.patch.622bbe65cf98@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.patch.622bbe65cf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2445872583
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
> @@ -42,6 +42,9 @@
>  #'' true;
>  
>  let
> +  # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv.
> +  stdenv' = if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;

Same as `atf`.

Frankly, these should probably go in the overlays in `pkgs/stdenv/darwin`, though, as it is knowledge based on the specific set‐up of that `stdenv`, which can change over time.
