From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: prepare Rust packages for structuredAttrs by putting variables in env
Date: Thu, 08 Jan 2026 21:16:45 +0000
Message-ID: <478053.rc2673934379@nixpkgs.nixlore.dev>
In-Reply-To: <478053.patch.dca3a7ef6949@nixpkgs.nixlore.dev>
References: <478053@nixpkgs.nixlore.dev> <478053.patch.dca3a7ef6949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478053#discussion_r2673934379
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
> @@ -19,14 +19,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -  ];
> +  # Requires nightly features
> +  env = {
> +    RUSTC_BOOTSTRAP = 1;
> +    # Without -headerpad, the following error occurs on x86_64-darwin
> +    # error: install_name_tool: changing install names or rpaths can't be redone for: ... because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
> +    NIX_LDFLAGS = toString (
> +      lib.optionals (with stdenv.hostPlatform; isDarwin && isx86_64) [

This could probably be `optionalString`, seeing as it's just a singleton list that needs stringifying anyway.
