From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zed-editor: 1.3.6 -> 1.25.3
Date: Sat, 24 Oct 2026 11:22:37 +0000
Message-ID: <578246.rc4366970760@nixpkgs.nixlore.dev>
In-Reply-To: <578246.patch.9ce9f0edcf6a@nixpkgs.nixlore.dev>
References: <578246@nixpkgs.nixlore.dev> <578246.patch.9ce9f0edcf6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578246#discussion_r4366970760
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -110,13 +112,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    postPatch = ''
>      # Disable upstream's rustflags overrides to avoid linker issues
>      rm .cargo/config.toml
>  
> +    # Path::is_empty is not stable in release-26.05's Rust 1.95.
> +    substituteInPlace crates/agent/src/tools/terminal_tool.rs \
> +      --replace-fail 'subpath.is_empty()' 'subpath.as_os_str().is_empty()'

Not needed when using `rustPackages_1_98.rustPlatform.buildRustPackage`
