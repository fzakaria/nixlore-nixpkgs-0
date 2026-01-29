From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 10:03:11 +0000
Message-ID: <471715.rc2740863835@nixpkgs.nixlore.dev>
In-Reply-To: <471715.rc2740274862@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev> <471715.rc2740274862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#discussion_r2740863835
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
> @@ -33,27 +52,54 @@ stdenv.mkDerivation rec {
> [...]
> +    ''}
> +
> +    ${lib.optionalString buildLV2 ''
> +      mkdir -p $out/lib/lv2
> +    ''}
> +
> +    ${lib.optionalString buildCLAP ''
> +      mkdir -p $out/lib/clap

Oh, right.
No, what you have now is better, imho.
