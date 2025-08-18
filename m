From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-user-share: Fix cross
Date: Mon, 18 Aug 2025 12:18:53 +0000
Message-ID: <434579.rc2282236801@nixpkgs.nixlore.dev>
In-Reply-To: <434579.rc2282030900@nixpkgs.nixlore.dev>
References: <434579@nixpkgs.nixlore.dev> <434579.rc2282030900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434579#discussion_r2282236801
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-user-share/package.nix b/pkgs/by-name/gn/gnome-user-share/package.nix
> @@ -78,6 +78,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    substituteInPlace src/meson.build \
> +      --replace-fail "'cp', 'src' / rust_target / meson.project_name(), '@OUTPUT@'," "'cp', 'src' / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / meson.project_name(), '@OUTPUT@',"
> +  '';
> +
> +  # For https://gitlab.gnome.org/GNOME/gnome-user-share/-/blob/7ffb23dd5af0fda75c66f03756798dc10e253c36/src/meson.build#L47
> +  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTarget;



> Also, I would weakly prefer passing `--target` to cargo but they are equivalent.

I did that initially https://github.com/NixOS/nixpkgs/commit/11c922202c1360a1da537ec4c43dd86a3ee8808d

> This should be `rustcTargetSpec`

Done
