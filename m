From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woomer: unbreak on aarch64-linux
Date: Wed, 18 Mar 2026 02:38:36 +0000
Message-ID: <492423.rc2950525729@nixpkgs.nixlore.dev>
In-Reply-To: <492423.patch.623d2ed3a065@nixpkgs.nixlore.dev>
References: <492423@nixpkgs.nixlore.dev> <492423.patch.623d2ed3a065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492423#discussion_r2950525729
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woomer/package.nix b/pkgs/by-name/wo/woomer/package.nix
> @@ -22,7 +22,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  cargoHash = "sha256-xll/A0synEsXy9kPThA3bR8LRuAOQH0T6CAfIEoYJ0w=";
> +  cargoPatches = [
> +    # added because the maintainer isn't responding
> +    # resolves https://github.com/raylib-rs/raylib-rs/issues/74
> +    # remove when https://github.com/coffeeispower/woomer/pull/30 is merged
> +    (fetchpatch {
> +      url = "https://github.com/coffeeispower/woomer/pull/30.patch";

It'd probably be best to vendor this patch until it's merged upstream, as the current URL points to content that may change (i.e., if the PR is updated) or be GC'd by GitHub
