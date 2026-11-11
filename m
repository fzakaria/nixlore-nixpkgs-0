From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modrinth-app-unwrapped: fix build; turbo-unwrapped: 2.11.7 -> 2.11.10
Date: Wed, 11 Nov 2026 13:38:43 +0000
Message-ID: <584442.rc4538566419@nixpkgs.nixlore.dev>
In-Reply-To: <584442.patch.af413ca247c7@nixpkgs.nixlore.dev>
References: <584442@nixpkgs.nixlore.dev> <584442.patch.af413ca247c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584442#discussion_r4538566419
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
> @@ -66,7 +72,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    env = {
>      # Use vendored ghostty source and dependencies.
>      GHOSTTY_SOURCE_DIR = ghostty-src;
> -    GHOSTTY_ZIG_SYSTEM_DIR = ghostty-deps;
> +    GHOSTTY_ZIG_SYSTEM_DIR = callPackage ./deps.nix {
> +      name = "${finalAttrs.pname}-cache-${finalAttrs.version}";
> +    };

does `zig_0_17.fetchDeps` work instead of using zon2nix?
