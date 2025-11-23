From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sun, 23 Nov 2025 17:03:05 +0000
Message-ID: <460710.rc2554205735@nixpkgs.nixlore.dev>
In-Reply-To: <460710.rc2554135458@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.rc2554135458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2554205735
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -125,19 +144,53 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -  postInstall = ''
> -    wrapProgram $out/bin/opencode \
> +    mkdir -p $out/lib/opencode
> +    # Copy the bundled dist directory
> +    cp -r dist $out/lib/opencode/
> +
> +    # Fix WASM paths in worker.ts - use absolute paths to the installed location
> +    # Main wasm is tree-sitter-<hash>.wasm, language wasms are tree-sitter-<lang>-<hash>.wasm

That one isn't actually from me 🙄
