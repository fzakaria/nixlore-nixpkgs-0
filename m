From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freifunk-meshviewer: init at 12.6.0
Date: Mon, 13 Oct 2025 18:12:22 +0000
Message-ID: <451741.rc2427013475@nixpkgs.nixlore.dev>
In-Reply-To: <451741.patch.69ad974f1ca5@nixpkgs.nixlore.dev>
References: <451741@nixpkgs.nixlore.dev> <451741.patch.69ad974f1ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451741#discussion_r2427013475
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freifunk-meshviewer/package.nix b/pkgs/by-name/fr/freifunk-meshviewer/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "freifunk-meshviewer";
> +
> +  version = "12.6.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/freifunk/meshviewer/releases/download/v${finalAttrs.version}/meshviewer-build.zip";

This should be built with `buildNpmPackage`, rather than extracted.
