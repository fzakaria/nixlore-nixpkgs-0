From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comaps: 2026.03.23-5 -> 2026.06.05-11
Date: Sat, 27 Jun 2026 09:28:27 +0000
Message-ID: <535408.rc3485756429@nixpkgs.nixlore.dev>
In-Reply-To: <535408.patch.4b5f0a166da3@nixpkgs.nixlore.dev>
References: <535408@nixpkgs.nixlore.dev> <535408.patch.4b5f0a166da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535408#discussion_r3485756429
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
> @@ -108,11 +143,13 @@ organicmaps.overrideAttrs (oldAttrs: rec {
> [...]
>      description = "Community-led fork of Organic Maps";
>      homepage = "https://comaps.app";
> -    changelog = "https://codeberg.org/comaps/comaps/releases/tag/v${version}";
> +    changelog = "https://codeberg.org/comaps/comaps/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
>      maintainers = [ lib.maintainers.ryand56 ];
> -    mainProgram = "comaps";
> +    platforms = lib.platforms.linux;

According to the comaps website darwin is supported. If it doesn't build despite being supported we should set `broken` instead
