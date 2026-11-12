From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] exult: modernize
Date: Thu, 12 Nov 2026 07:27:56 +0000
Message-ID: <586923.rc4547533610@nixpkgs.nixlore.dev>
In-Reply-To: <586923.patch.8ce391b48894@nixpkgs.nixlore.dev>
References: <586923@nixpkgs.nixlore.dev> <586923.patch.8ce391b48894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586923#discussion_r4547533610
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exult/package.nix b/pkgs/by-name/ex/exult/package.nix
> @@ -44,26 +61,86 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru.updateScript = nix-update-script {
> -    extraArgs = [
> -      "--use-github-releases"
> -      "--version-regex=^v(\\d+\\.\\d+\\.\\d+)$"
> -    ];
> +  passthru = {
> +    audioPack = fetchzip {
> +      url = "mirror://sourceforge/exult/exult-data/exult_audio.zip";

Is there a versioned URL we can use to make this less likely to break at build time in case of updates?
